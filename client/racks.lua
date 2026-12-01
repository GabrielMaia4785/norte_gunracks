-- norte_gunracks — client
--
-- Every rack (prop_cs_gunrack and the props in data/props.lua) near the player (AddAction with at.model and
-- onFound / onLost) asks the server what it holds and draws the stored weapons, attached to the prop at the slots of
-- its model. The rack has two E options, one at a time:
--   "Store weapon", with a weapon in hand: a ghost copy of it shows the slot, the arrows pick another, E stores it.
--   "Take weapon", with free hands: the chosen weapon lifts a little, the arrows pick another, E takes it.
-- Backspace cancels both.
--
-- Racks with doors (doors in data/props.lua) have "Open" and "Close": each door is a local object attached to the
-- body at its hinge, which swings when the server says it opened or closed. Slots with on = n are attached to door n
-- and swing with it. On safes (code = true), "Open safe" asks for the code on the keypad; the first one sets it.
--
-- whip_core identifies a prop's prompt point by its position, and only removes it when the player walks away: a
-- rack that moved or disappeared (a /gunrack ghost, a deleted prop) left repeated points. When that happens the
-- actions are declared again (refreshPrompts), which clears the points and puts them back on the real racks.
--
-- Weapons and doors are local objects: each client draws its own from what the server says.

-- Racks are tracked by entity, not by whip_core's prop id: that id carries each action's name and the position the
-- prop was seen at, so it changes between actions and while a freshly created prop is still moving.
local Rack = GunRacks
local Doors = Config.Doors
local Code = Config.Code
local racks = {}      -- [entity] = { entity, model, key, coords, items, objects, pooled, doorEnts, open?, ... }
local byKey = {}      -- [rack key] = entity
local MODEL_BY_HASH = {}
for _, model in ipairs(Rack.Models) do MODEL_BY_HASH[joaat(model) & 0xFFFFFFFF] = model end
local picking = false

local KEYS = { prev = 174, next = 175, confirm = 38, cancel = 177 }   -- left arrow, right arrow, E, Backspace
local PICK_HINT = 'Slot %d of %d%s  |  [←] [→] Choose  |  [E] Store  |  [Backspace] Cancel'
local TAKE_HINT = '%s · slot %d%s  |  [←] [→] Choose  |  [E] Take  |  [Backspace] Cancel'
local LIFT = 0.06     -- metres the chosen weapon rises, on the rack's up axis

--- ' (SMG)' and the like, for the text while choosing; empty on prop_cs_gunrack.
local function classText(model, slot)
    local cls = Rack.SlotClass(model, slot)
    local name = cls and Config.ClassNames[cls]
    return name and (' (%s)'):format(name) or ''
end

-- ===================================================================================================
-- Utilities
-- ===================================================================================================

local function loadModel(hash)
    if not IsModelInCdimage(hash) or not IsModelValid(hash) then return false end
    RequestModel(hash)
    local limit = GetGameTimer() + 5000
    while not HasModelLoaded(hash) do
        if GetGameTimer() > limit then return false end
        Wait(10)
    end
    return true
end

local function deleteEntity(ent)
    if ent and DoesEntityExist(ent) then
        SetEntityAsMissionEntity(ent, true, true)
        DeleteObject(ent)
    end
end

--- Slots come from the server with integer keys; a JSON on the way could turn them into strings.
local function normalise(items)
    local out = {}
    if type(items) ~= 'table' then return out end
    for slot, entry in pairs(items) do
        local n = math.tointeger(tonumber(slot))
        if n and type(entry) == 'table' and type(entry.item) == 'string' then
            out[n] = {
                item = entry.item,
                attachments = type(entry.attachments) == 'table' and entry.attachments or nil,
                magazine = type(entry.magazine) == 'string' and entry.magazine or nil,
                tint = math.tointeger(tonumber(entry.tint)),
            }
        end
    end
    return out
end

--- The entity a slot is attached to: the rack, or door n for slots with on = n.
local function holderOf(r, fit)
    if fit.on then
        local door = r.doorEnts and r.doorEnts[fit.on]
        return door and DoesEntityExist(door) and door or nil
    end
    return r.entity
end

--- Puts `obj` in the same interior room as `parent`. Inside an MLO, GTA draws each entity only when its room is in
--- view; a script object stays in the room its origin fell in (or outside), so weapons and doors vanished depending
--- on where you looked from. Outside an interior, clears any room (a pooled weapon object may come from another rack).
local function sameRoom(obj, parent)
    if not (obj and DoesEntityExist(obj) and parent and DoesEntityExist(parent)) then return end
    local interior = GetInteriorFromEntity(parent)
    local room = GetRoomKeyFromEntity(parent)
    if interior ~= 0 and room ~= 0 then
        ForceRoomForEntity(obj, interior, room)
        if GetRoomKeyFromEntity(obj) ~= room then
            -- the interior id ForceRoomForEntity accepts may be the one at the coords
            local c = GetEntityCoords(parent)
            local other = GetInteriorAtCoords(c.x, c.y, c.z)
            if other ~= 0 and other ~= interior then ForceRoomForEntity(obj, other, room) end
        end
    else
        ClearRoomForEntity(obj)
    end
end

--- A weapon attached to the rack at its model's slot (rotation order 2, as measured). `lift` raises it.
local function attachToRack(obj, r, fit, lift)
    local holder = holderOf(r, fit)
    if not holder then return false end
    AttachEntityToEntity(obj, holder, 0, fit.offset.x, fit.offset.y, fit.offset.z + (lift or 0.0),
        fit.rot.x, fit.rot.y, fit.rot.z, false, false, false, false, 2, true)
    sameRoom(obj, r.entity)
    return true
end

--- A local object with a weapon's model, without collision, attached to a rack slot.
local function spawnProp(r, weapon, slot)
    local fit = Rack.SlotFor(r.model, weapon, slot)
    local info = Rack.WeaponInfo(weapon)
    if not fit or not info or not info.prop then return nil end
    local hash = joaat(info.prop)
    if not loadModel(hash) then return nil end
    local c = GetEntityCoords(r.entity)
    local obj = CreateObject(hash, c.x, c.y, c.z, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    if not obj or obj == 0 then return nil end
    SetEntityCollision(obj, false, false)
    if not attachToRack(obj, r, fit) then
        deleteEntity(obj)
        return nil
    end
    return obj, info
end

-- ===================================================================================================
-- Weapons with their components: CreateWeaponObject
-- ===================================================================================================
--
-- To show attachments and magazine, a rack weapon is a GTA weapon object, which accepts components. On GTA V
-- Enhanced, deleting these objects sometimes crashes the game (citizenfx/rfc #495): so they are never deleted, they
-- are hidden and reused.

local WO = GunRacks.WeaponObject   -- client/weapon_objects.lua: the weapon object pool and dressing

local function releaseGun(obj, weapon) WO.Release(obj, weapon) end

--- A slot's weapon as it was stored: mounted attachments and its magazine (none without one). Only when the weapon's
--- GTA model is the one the slots were measured on; otherwise (the Assault Rifle, measured on the
--- whip_gunprop_assaultrifle prop) the plain prop, without components. Returns the object and whether it is pooled.
local function spawnWeapon(r, entry, slot)
    local weapon = entry.item
    local fit = Rack.SlotFor(r.model, weapon, slot)
    local info = Rack.WeaponInfo(weapon)
    local w = GunRacks.Gunny.Weapons[weapon]
    if not fit or not info or not w or not w.hash or not info.prop then return nil end
    if not holderOf(r, fit) then return nil end

    if not WO.SameModel(weapon, info.prop) then return spawnProp(r, weapon, slot), false end

    local obj = WO.Take(weapon, GetEntityCoords(r.entity))
    if not obj then return spawnProp(r, weapon, slot), false end
    WO.Dress(obj, entry)   -- magazine, attachments and tint, as stored

    attachToRack(obj, r, fit)
    return obj, true
end

-- ===================================================================================================
-- Doors
-- ===================================================================================================

--- Attaches each door to the body at its hinge, opened by fraction r.doorK (0 closed, 1 open).
local function attachDoors(r)
    local t = Rack.Type(r.model)
    for i, d in ipairs(t.doors or {}) do
        local ent = r.doorEnts[i]
        if ent and DoesEntityExist(ent) then
            AttachEntityToEntity(ent, r.entity, 0, d.hinge.x, d.hinge.y, d.hinge.z, 0.0, 0.0, d.open * (r.doorK or 0.0),
                false, false, false, false, 2, true)
        end
    end
end

local function spawnDoors(r)
    local t = Rack.Type(r.model)
    r.doorEnts = r.doorEnts or {}
    local c = GetEntityCoords(r.entity)
    for i, d in ipairs(t.doors or {}) do
        if not (r.doorEnts[i] and DoesEntityExist(r.doorEnts[i])) then
            local hash = joaat(d.model)
            if loadModel(hash) then
                local ent = CreateObject(hash, c.x, c.y, c.z, false, false, false)
                SetModelAsNoLongerNeeded(hash)
                SetEntityCollision(ent, false, false)
                r.doorEnts[i] = ent
                sameRoom(ent, r.entity)
            end
        end
    end
    r.doorK = r.open and 1.0 or 0.0
    attachDoors(r)
end

local function deleteDoors(r)
    for _, ent in pairs(r.doorEnts or {}) do deleteEntity(ent) end
    r.doorEnts = {}
end

--- Swings the doors to their new state over Doors.AnimMs. A new swing interrupts the previous one.
local function swingDoors(r)
    r.swing = (r.swing or 0) + 1
    local my = r.swing
    local from = r.doorK or 0.0
    local to = r.open and 1.0 or 0.0
    CreateThread(function()
        local t0 = GetGameTimer()
        while r.swing == my and racks[r.entity] == r do
            local k = math.min(1.0, (GetGameTimer() - t0) / Doors.AnimMs)
            local e = k * k * (3 - 2 * k)
            r.doorK = from + (to - from) * e
            attachDoors(r)
            if k >= 1.0 then break end
            Wait(0)
        end
    end)
end

-- ===================================================================================================
-- Stored weapons
-- ===================================================================================================

local function clearVisuals(r)
    for slot, obj in pairs(r.objects) do
        local pooled = r.pooled and r.pooled[slot]
        if pooled then releaseGun(obj, pooled) else deleteEntity(obj) end
    end
    r.objects, r.pooled = {}, {}
end

local function take(r, slot)
    local ok, why = Whip.core:Callback('norte_gunracks:take', r.model, r.coords.x, r.coords.y, r.coords.z, slot)
    if ok == true then
        Whip.core:Notify('Weapon taken from the rack', 'success')
    else
        Whip.core:Notify(why or 'Could not take the weapon', 'error')
    end
end

local function drawRack(r)
    clearVisuals(r)
    if not DoesEntityExist(r.entity) then return end
    for slot, entry in pairs(r.items) do
        local obj, pooled = spawnWeapon(r, entry, slot)
        if obj then
            r.objects[slot] = obj
            if pooled then r.pooled[slot] = entry.item end
        end
    end
end

local function modelOf(ent)
    if not ent or ent == 0 or not DoesEntityExist(ent) then return nil end
    return MODEL_BY_HASH[GetEntityModel(ent) & 0xFFFFFFFF]
end

local function forget(ent)
    local r = racks[ent]
    if not r then return end
    clearVisuals(r)
    deleteDoors(r)
    racks[ent] = nil
    if byKey[r.key] == ent then byKey[r.key] = nil end
end

-- Racks another resource uses with its own rules (e.g. a police locker): that resource's server puts their
-- positions in GlobalState.norte_gunracks_ignore = { { x, y, z }, ... }. A prop within 1.5 m of one of them is not
-- handled here (no weapons drawn, no options, no prompt point).
local ignoredEnts = {}   -- [entity] = true: other resources' props (IgnoreEntity export)

local function ignored(ent)
    if ignoredEnts[ent] then return true end
    local list = GlobalState.norte_gunracks_ignore
    if type(list) ~= 'table' or next(list) == nil then return false end
    local c = GetEntityCoords(ent)
    for _, p in pairs(list) do
        if type(p) == 'table' then
            local x, y, z = tonumber(p.x or p[1]), tonumber(p.y or p[2]), tonumber(p.z or p[3])
            if x and y and z and #(c - vector3(x, y, z)) < 1.5 then return true end
        end
    end
    return false
end

--- This entity's rack record, created or rebuilt if it moved; in that case it asks the server for the contents
--- (waits for the answer). nil if the entity is not a rack.
local function track(ent)
    local model = modelOf(ent)
    if not model or ignored(ent) then return nil end
    local c = GetEntityCoords(ent)
    local key = Rack.RackKey(model, c.x, c.y, c.z)
    local r = racks[ent]
    if r and r.key == key then return r end
    if r then forget(ent) end
    local other = byKey[key]
    if other and other ~= ent then forget(other) end   -- the same rack with another entity (prop recreated)

    local t = Rack.Type(model)
    r = { entity = ent, model = model, hasDoors = t.doors ~= nil, code = t.code, key = key, coords = c, items = {},
          objects = {}, pooled = {}, doorEnts = {} }
    racks[ent] = r
    byKey[key] = ent

    local answer = Whip.core:Callback('norte_gunracks:get', model, c.x, c.y, c.z)
    if racks[ent] ~= r then return racks[ent] end   -- rebuilt or lost meanwhile
    if type(answer) == 'table' then
        r.items = normalise(answer.items)
        r.open = answer.open == true
        r.hasCode = answer.hasCode == true
    end
    if r.hasDoors then spawnDoors(r) end
    drawRack(r)
    return r
end

--- Once a second while racks are tracked: forgets those that disappeared or are far away, and tracks again one that
--- moved once it stops (the same position on two passes), so a prop being placed does not ask for its contents at
--- every step.
local refreshPrompts   -- declared further down, with the actions
local refreshAt = nil

--- Asks for a prompt cleanup shortly (several changes in a row give one).
local function promptsChanged()
    refreshAt = GetGameTimer() + 1500
end

local watching = false
local function ensureWatch()
    if watching then return end
    watching = true
    CreateThread(function()
        while next(racks) do
            local me = GetEntityCoords(PlayerPedId())
            for ent, r in pairs(racks) do
                if modelOf(ent) ~= r.model or #(me - r.coords) > Config.DrawDistance + 20.0 then
                    if modelOf(ent) ~= r.model then promptsChanged() end
                    forget(ent)
                elseif not picking then
                    local c = GetEntityCoords(ent)
                    local key = Rack.RackKey(r.model, c.x, c.y, c.z)
                    if key == r.key then
                        r.pendingKey = nil
                    elseif key == r.pendingKey then
                        promptsChanged()
                        CreateThread(function() track(ent) end)
                    else
                        r.pendingKey = key
                    end
                end
            end
            if refreshAt and GetGameTimer() >= refreshAt and not picking then
                refreshAt = nil
                refreshPrompts()
            end
            Wait(1000)
        end
        watching = false
    end)
end

--- The rack of an interaction: the tracked one, or tracked now (waits for the server).
local function rackFromCtx(ctx)
    local ent = ctx and ctx.entity
    if not modelOf(ent) then return nil end
    local r = track(ent)
    if r then ensureWatch() end
    return r
end

local function rackFound(ctx)
    if track(ctx.entity) then ensureWatch() end
end

local function rackLost(ctx)
    local ent = ctx.entity
    if ent and racks[ent] and not modelOf(ent) then
        forget(ent)
        promptsChanged()
    end
end

-- A rack prop appeared or disappeared (/gunrack, client/placement.lua).
AddEventHandler('norte_gunracks:propsChanged', function()
    if refreshPrompts then refreshPrompts() end
end)

RegisterNetEvent('norte_gunracks:update', function(key, items)
    if type(key) ~= 'string' then return end
    local ent = byKey[key]
    local r = ent and racks[ent]
    if not r then return end
    r.items = normalise(items)
    drawRack(r)
end)

RegisterNetEvent('norte_gunracks:door', function(key, open)
    if type(key) ~= 'string' then return end
    local ent = byKey[key]
    local r = ent and racks[ent]
    if not r or not r.hasDoors then return end
    r.open = open == true
    if r.code then r.hasCode = true end
    swingDoors(r)   -- a choice in progress on this rack ends by itself (stillUsable) when it closes
end)

-- ===================================================================================================
-- Store: choosing the slot
-- ===================================================================================================

local function freeSlots(r, weapon)
    local out = {}
    for i = 1, Rack.SlotCount(r.model) do
        if Rack.CanUseSlot(r.model, weapon, i, r.items) then out[#out + 1] = i end
    end
    return out
end

local function stillUsable(r)
    if r.hasDoors and not r.open then return false end
    return true
end

--- The chosen slot, or nil if the player cancelled or walked away.
local function chooseSlot(r, weapon)
    local slots = freeSlots(r, weapon)
    if #slots == 0 then return nil, 'No free slot for this weapon' end

    local info = Rack.WeaponInfo(weapon)
    local hash = info and info.prop and joaat(info.prop)
    if not hash or not loadModel(hash) then return nil, 'Could not show the weapon' end

    local c = GetEntityCoords(r.entity)
    local ghost = CreateObject(hash, c.x, c.y, c.z, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    SetEntityCollision(ghost, false, false)
    SetEntityAlpha(ghost, 170, false)

    local index, chosen = 1, nil
    local count = Rack.SlotCount(r.model)
    local function show()
        local slot = slots[index]
        DetachEntity(ghost, false, false)
        attachToRack(ghost, r, Rack.SlotFor(r.model, weapon, slot))
        Whip.core:ShowText(PICK_HINT:format(slot, count, classText(r.model, slot)), { position = 'bottom', icon = 'place' })
    end

    Whip.core:BlockControls('norte_gunracks_pick', {
        controls = { KEYS.prev, KEYS.next, KEYS.confirm, KEYS.cancel, 24, 25, 37, 44, 140, 141, 142, 199, 200 },
        mode = true,
    })
    show()

    local startedAt = GetGameTimer()
    while picking do
        local ped = PlayerPedId()
        if IsEntityDead(ped) or not DoesEntityExist(r.entity) or not stillUsable(r) then break end
        if #(GetEntityCoords(ped) - r.coords) > Config.Reach + 1.0 then break end
        if not exports.whip_gunny:IsWeaponDrawn() then break end

        if IsDisabledControlJustPressed(0, KEYS.prev) then
            index = index > 1 and index - 1 or #slots
            show()
        elseif IsDisabledControlJustPressed(0, KEYS.next) then
            index = index < #slots and index + 1 or 1
            show()
        end

        -- The E that opened this does not count: only a new E, after 250 ms.
        if GetGameTimer() - startedAt > 250 and IsDisabledControlJustPressed(0, KEYS.confirm) then
            chosen = slots[index]
            break
        end
        if IsDisabledControlJustPressed(0, KEYS.cancel) then break end
        Wait(0)
    end

    deleteEntity(ghost)
    Whip.core:HideText()
    Whip.core:UnblockControls('norte_gunracks_pick')
    return chosen
end

local function storeWeapon(ctx)
    if picking then return end
    local r = rackFromCtx(ctx)
    if not r then
        if ctx.refuse then ctx.refuse('The rack is still loading') end
        return
    end

    local drawn = exports.whip_gunny:GetDrawnWeapon()
    if not drawn then
        if ctx.refuse then ctx.refuse('You need a weapon in your hand') end
        return
    end
    if not Rack.Fits(r.model, drawn.item) then
        if ctx.refuse then ctx.refuse('This weapon does not fit this rack') end
        return
    end

    picking = true
    local ok, slot, why = pcall(chooseSlot, r, drawn.item)
    picking = false
    if not ok then
        print('[norte_gunracks] ' .. tostring(slot))
        Whip.core:HideText()
        Whip.core:UnblockControls('norte_gunracks_pick')
        return
    end
    if not slot then
        if why then Whip.core:Notify(why, 'error') end
        return
    end

    -- The weapon goes to the holster first: gunny saves its rounds before it leaves the pockets.
    local free, blocked = Whip.core:FreeHands()
    if not free then
        Whip.core:Notify(blocked or 'You cannot store the weapon right now', 'error')
        return
    end

    local done, err = Whip.core:Callback('norte_gunracks:store', r.model, r.coords.x, r.coords.y, r.coords.z,
        slot, { sub = drawn.pocket or 'player', slot = drawn.slot })
    if done == true then
        Whip.core:Notify(('%s stored in slot %d'):format(drawn.label or 'Weapon', slot), 'success')
    else
        Whip.core:Notify(err or 'Could not store the weapon', 'error')
    end
end

-- ===================================================================================================
-- Take: choosing the weapon
-- ===================================================================================================

local function occupiedSlots(r)
    local out = {}
    for slot in pairs(r.items) do out[#out + 1] = slot end
    table.sort(out)
    return out
end

--- The chosen weapon's slot, or nil if the player cancelled or walked away. The chosen one rises LIFT metres; the
--- others stay put. If the rack changes meanwhile (another player), the list and the lifted weapon follow.
local function chooseTake(r)
    local slots = occupiedSlots(r)
    if #slots == 0 then return nil, 'The rack is empty' end

    local index, chosen = 1, nil
    local liftedObj, liftedSlot = nil, nil

    local function lower()
        if liftedObj and DoesEntityExist(liftedObj) and r.items[liftedSlot] then
            local fit = Rack.SlotFor(r.model, r.items[liftedSlot].item, liftedSlot)
            if fit then
                DetachEntity(liftedObj, false, false)
                attachToRack(liftedObj, r, fit)
            end
        end
        liftedObj, liftedSlot = nil, nil
    end

    local function show()
        lower()
        local slot = slots[index]
        local entry = r.items[slot]
        local obj = r.objects[slot]
        local fit = entry and Rack.SlotFor(r.model, entry.item, slot)
        if obj and fit and DoesEntityExist(obj) then
            DetachEntity(obj, false, false)
            attachToRack(obj, r, fit, LIFT)
            liftedObj, liftedSlot = obj, slot
        end
        local info = entry and Rack.WeaponInfo(entry.item)
        Whip.core:ShowText(TAKE_HINT:format(info and info.label or 'Weapon', slot, classText(r.model, slot)),
            { position = 'bottom', icon = 'pickup' })
    end

    Whip.core:BlockControls('norte_gunracks_pick', {
        controls = { KEYS.prev, KEYS.next, KEYS.confirm, KEYS.cancel, 24, 25, 37, 44, 140, 141, 142, 199, 200 },
        mode = true,
    })
    show()

    local startedAt = GetGameTimer()
    while picking do
        local ped = PlayerPedId()
        if IsEntityDead(ped) or not DoesEntityExist(r.entity) or not stillUsable(r) then break end
        if #(GetEntityCoords(ped) - r.coords) > Config.Reach + 1.0 then break end
        if exports.whip_gunny:IsWeaponDrawn() then break end

        -- The rack changed (the server sent new contents and the weapons were redrawn).
        local current = slots[index]
        local now = occupiedSlots(r)
        if #now == 0 then break end
        if #now ~= #slots or r.objects[current] ~= liftedObj then
            slots = now
            index = 1
            for i, s in ipairs(slots) do
                if s == current then index = i end
            end
            liftedObj = nil
            show()
        end

        if IsDisabledControlJustPressed(0, KEYS.prev) then
            index = index > 1 and index - 1 or #slots
            show()
        elseif IsDisabledControlJustPressed(0, KEYS.next) then
            index = index < #slots and index + 1 or 1
            show()
        end

        if GetGameTimer() - startedAt > 250 and IsDisabledControlJustPressed(0, KEYS.confirm) then
            chosen = slots[index]
            break
        end
        if IsDisabledControlJustPressed(0, KEYS.cancel) then break end
        Wait(0)
    end

    lower()
    Whip.core:HideText()
    Whip.core:UnblockControls('norte_gunracks_pick')
    return chosen
end

local function takeWeapon(ctx)
    if picking then return end
    local r = rackFromCtx(ctx)
    if not r then
        if ctx.refuse then ctx.refuse('The rack is still loading') end
        return
    end

    picking = true
    local ok, slot, why = pcall(chooseTake, r)
    picking = false
    if not ok then
        print('[norte_gunracks] ' .. tostring(slot))
        Whip.core:HideText()
        Whip.core:UnblockControls('norte_gunracks_pick')
        return
    end
    if not slot then
        if why then Whip.core:Notify(why, 'error') end
        return
    end
    take(r, slot)
end

-- ===================================================================================================
-- Doors and codes
-- ===================================================================================================
--
-- The code is typed on the door's keypad (client/keypad.lua), in a separate thread: onSelect returns at once and the
-- prompt closes. Without the door drawn (the model did not load), it is asked in a whip_core dialog (Input).

local function doorCall(r, action, code)
    return Whip.core:Callback('norte_gunracks:door', action, r.model, r.coords.x, r.coords.y, r.coords.z, code or '')
end

--- Asks for the code in a dialog. Returns the text, or nil if the player closed the dialog.
local function askCode(title)
    local values = Whip.core:Input(title, {
        { type = 'password', label = ('Code (%d to %d digits)'):format(Code.Min, Code.Max), required = true },
    })
    local code = type(values) == 'table' and tostring(values[1] or '') or nil
    if not code or code == '' then return nil end
    if not code:match('^%d+$') or #code < Code.Min or #code > Code.Max then
        Whip.core:Notify(('The code must have %d to %d digits'):format(Code.Min, Code.Max), 'error')
        return nil
    end
    return code
end

--- The door holding this safe's keypad and the keypad (Config.Keypads), or nil if it is not drawn.
local function keypadDoor(r)
    local kp = Config.Keypads and Config.Keypads[r.model]
    local door = kp and r.doorEnts and r.doorEnts[kp.door]
    if door and DoesEntityExist(door) then return door, kp end
    return nil
end

local function setCode(r, title)
    local door, kp = keypadDoor(r)
    if door then
        local saved = GunRacks.Keypad.Run(door, kp, 'NEW CODE', function(code)
            return doorCall(r, 'setcode', code)
        end)
        if saved then Whip.core:Notify('Safe code saved', 'success') end
        return
    end
    local code = askCode(title)
    if not code then return end
    local ok, why = doorCall(r, 'setcode', code)
    if ok == true then
        Whip.core:Notify('Safe code saved', 'success')
    else
        Whip.core:Notify(why or 'Could not save the code', 'error')
    end
end

local busyDoor = false

--- Runs fn(r) in a separate thread, one at a time, with the interaction's rack.
local function doorTask(ctx, fn)
    local ent = ctx and ctx.entity
    if busyDoor then return end
    busyDoor = true
    CreateThread(function()
        local ok, err = pcall(function()
            local r = modelOf(ent) and track(ent)
            if r then
                ensureWatch()
                fn(r)
            end
        end)
        if not ok then print('[norte_gunracks] ' .. tostring(err)) end
        busyDoor = false
    end)
end

local function openDoors(ctx)
    doorTask(ctx, function(r)
        if not r.code then
            local ok, why = doorCall(r, 'open')
            if ok ~= true then Whip.core:Notify(why or 'Could not open it', 'error') end
            return
        end
        if not r.hasCode then
            setCode(r, 'Choose the safe code')
            return
        end
        local door, kp = keypadDoor(r)
        if door then
            local opened = GunRacks.Keypad.Run(door, kp, 'CODE', function(code)
                local ok, why = doorCall(r, 'open', code)
                if ok == true then return true end
                if why == 'nocode' then r.hasCode = false end
                PlaySoundFrontend(-1, 'Hack_Failed', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
                return false, why
            end)
            if opened then PlaySoundFrontend(-1, 'Hack_Success', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true) end
            return
        end
        local code = askCode('Safe code')
        if not code then return end
        local ok, why = doorCall(r, 'open', code)
        if ok == true then
            PlaySoundFrontend(-1, 'Hack_Success', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
        elseif why == 'nocode' then
            r.hasCode = false
            Whip.core:Notify('This safe has no code yet: choose one', 'info')
        else
            PlaySoundFrontend(-1, 'Hack_Failed', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
            Whip.core:Notify(why or 'Wrong code', 'error')
        end
    end)
end

local function closeDoors(ctx)
    doorTask(ctx, function(r)
        local ok, why = doorCall(r, 'close')
        if ok ~= true then Whip.core:Notify(why or 'Could not close it', 'error') end
    end)
end

-- ===================================================================================================
-- Declarations
-- ===================================================================================================

local function rackOf(ctx)
    return ctx and ctx.entity and racks[ctx.entity] or nil
end

local function usable(ctx)
    -- another resource's rack (GlobalState.norte_gunracks_ignore): the options are its own, not these
    if ctx and ctx.entity and ignored(ctx.entity) then return false end
    -- a prop that was already deleted (whip_core's point was still there): nothing to do on it
    if ctx and ctx.entity and not DoesEntityExist(ctx.entity) then return false end
    local r = rackOf(ctx)
    if r and r.hasDoors and not r.open then return false end
    return true
end

local function actionFor(model)
    local t = Rack.Type(model)
    local options = {
        {
            id = 'store',
            label = 'Store weapon',
            icon = 'place',
            canInteract = function(ctx)
                return not picking and usable(ctx) and exports.whip_gunny:IsWeaponDrawn() == true
            end,
            onSelect = storeWeapon,
        },
        {
            id = 'take',
            label = 'Take weapon',
            icon = 'pickup',
            canInteract = function(ctx)
                if picking or not usable(ctx) or exports.whip_gunny:IsWeaponDrawn() == true then return false end
                local r = rackOf(ctx)
                return r ~= nil and next(r.items) ~= nil
            end,
            onSelect = takeWeapon,
        },
    }
    if t.doors then
        table.insert(options, 1, {
            id = 'open',
            label = t.code and 'Open safe' or 'Open doors',
            icon = 'unlock',
            canInteract = function(ctx)
                local r = rackOf(ctx)
                return not picking and not busyDoor and r ~= nil and not r.open
            end,
            onSelect = openDoors,
        })
        options[#options + 1] = {
            id = 'close',
            label = t.code and 'Close safe' or 'Close doors',
            icon = 'lock',
            canInteract = function(ctx)
                local r = rackOf(ctx)
                return not picking and not busyDoor and r ~= nil and r.open == true
            end,
            onSelect = closeDoors,
        }
        if t.code then
            options[#options + 1] = {
                id = 'code',
                label = 'Change code',
                icon = 'settings',
                canInteract = function(ctx)
                    local r = rackOf(ctx)
                    return not picking and not busyDoor and r ~= nil and r.open == true
                end,
                onSelect = function(ctx)
                    doorTask(ctx, function(r) setCode(r, 'New safe code') end)
                end,
            }
        end
    end
    -- The point in front of the rack (Config.PromptOffsets); without a line, whip_core's default.
    local at = { model = model }
    local off = Config.PromptOffsets and Config.PromptOffsets[model]
    if off then
        at.offset = vector3(off.x, off.y, off.z)
        at.heading = off.w
    end
    return {
        id = 'rack_' .. model,
        at = at,
        label = t.label,
        icon = t.code and 'lock' or 'place',
        reach = Config.Reach,
        -- other resources' racks (ignored) do not show the point
        canInteract = function(ctx)
            local e = ctx and ctx.entity
            return not (e and (ignored(e) or not DoesEntityExist(e)))
        end,
        onFound = rackFound,
        onLost = rackLost,
        options = options,
    }
end

--- Declares the actions again: whip_core drops the points it had (repeated ones too) and puts one back on every
--- rack that is really there.
refreshPrompts = function()
    for _, model in ipairs(Rack.Models) do
        Whip.core:RemoveAction('rack_' .. model)
        Whip.core:AddAction(actionFor(model))
    end
end

Whip.register(function()
    -- whip_core (re)started: whatever was drawn is asked for again by each prop's onFound.
    for ent in pairs(racks) do forget(ent) end
    racks, byKey = {}, {}

    -- One point per rack model with all options, each only when it makes sense: two actions on the same model give
    -- two overlapping points, and whip_core would show only one of them.
    for _, model in ipairs(Rack.Models) do
        Whip.core:AddAction(actionFor(model))
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    picking = false
    for _, r in pairs(racks) do
        for _, obj in pairs(r.objects) do deleteEntity(obj) end
        deleteDoors(r)
    end
end)

-- ===================================================================================================
-- For other resources (e.g. a police weapon locker): rack measurements, read only
-- ===================================================================================================

--- How a weapon sits in a rack slot: { offset, rot, on? } (on = door n), or nil.
exports('GetRackFit', function(model, weapon, slot)
    local f = Rack.SlotFor(model, weapon, tonumber(slot))
    if not f then return nil end
    return { offset = f.offset, rot = f.rot, on = f.on }
end)

--- Can this weapon go in this slot, with these slots taken ({ [slot] = item })? true, or false and why.
exports('CanUseRackSlot', function(model, weapon, slot, occupied)
    return Rack.CanUseSlot(model, weapon, math.tointeger(tonumber(slot)) or 0, occupied or {})
end)

--- How many slots the model has, and the weapon's model (prop).
exports('GetRackSlotCount', function(model) return Rack.SlotCount(model) end)
exports('GetRackWeaponProp', function(weapon)
    local info = Rack.WeaponInfo(weapon)
    return info and info.prop or nil
end)

--- Puts an object in the same interior room as another (in an MLO, script objects vanished depending on the angle).
exports('SameRoom', function(obj, parent) sameRoom(obj, parent) end)

--- Another resource's prop (e.g. a police locker): this resource does not put its own options on it.
exports('IgnoreEntity', function(ent, on)
    if type(ent) ~= 'number' or ent == 0 then return end
    ignoredEnts[ent] = on ~= false or nil
    if on ~= false and racks[ent] then forget(ent) end
end)
