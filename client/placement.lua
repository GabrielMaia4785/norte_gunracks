-- norte_gunracks — racks placed by staff (client)
--
-- Creates the props from the server's list (GlobalState.norte_gunracks_placed) that are within
-- Config.Placement.SpawnDistance and deletes the ones left far away. They are local, frozen objects at the same
-- position on every client: each rack's key (model + position) is the same for everyone.
--
-- /gunrack [model] (server/placement.lua) starts placing: the prop shows as a ghost where the camera points, the mouse
-- wheel rotates it (Shift: fine), PageUp/PageDown raise and lower it, E places it and Backspace cancels.

if not Config.Placement.Enabled then return end

local P = Config.Placement
local spawned = {}     -- [id] = entity
local placing = false

local KEYS = { place = 38, cancel = 177, turnA = 15, turnB = 14, fine = 21, liftUp = 10, liftDown = 11 }
local HINT = '[E] Place  |  [Wheel] Rotate  |  [Shift + Wheel] Fine rotate  |  [PgUp] [PgDn] Height  |  [Backspace] Cancel'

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

local function changed()
    TriggerEvent('norte_gunracks:propsChanged')
end

-- ===================================================================================================
-- Placed props
-- ===================================================================================================

local function spawn(p)
    local hash = joaat(p.model)
    if not loadModel(hash) then return nil end
    local ent = CreateObjectNoOffset(hash, p.x, p.y, p.z, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    if not ent or ent == 0 then return nil end
    SetEntityHeading(ent, p.h + 0.0)
    FreezeEntityPosition(ent, true)
    -- Inside an interior, the prop goes to the room it was placed in: a script object would stay in the room its
    -- origin fell in and vanish depending on where you looked from.
    local interior = GetInteriorAtCoords(p.x, p.y, p.z)
    if interior ~= 0 and p.room then ForceRoomForEntity(ent, interior, p.room) end
    return ent
end

local function list()
    local l = GlobalState.norte_gunracks_placed
    return type(l) == 'table' and l or {}
end

local syncing, again = false, false

local function syncNow()
    local me = GetEntityCoords(PlayerPedId())
    local want = {}
    local any = false
    for _, p in ipairs(list()) do
        if type(p) == 'table' and p.id and GunRacks.Type(p.model) then
            local d = #(me - vector3(p.x, p.y, p.z))
            local ent = spawned[p.id]
            if ent and DoesEntityExist(ent) then
                -- the same id with another position or model (rebuilt list): create it again
                local c = GetEntityCoords(ent)
                if (GetEntityModel(ent) & 0xFFFFFFFF) ~= (joaat(p.model) & 0xFFFFFFFF) or #(c - vector3(p.x, p.y, p.z)) > 0.05 then
                    deleteEntity(ent)
                    spawned[p.id] = nil
                    ent = nil
                    any = true
                end
            end
            if d <= P.SpawnDistance + (ent and 10.0 or 0.0) then
                want[p.id] = true
                if not (ent and DoesEntityExist(ent)) then
                    spawned[p.id] = spawn(p)
                    any = any or spawned[p.id] ~= nil
                end
            end
        end
    end
    for id, ent in pairs(spawned) do
        if not want[id] then
            deleteEntity(ent)
            spawned[id] = nil
            any = true
        end
    end
    if any then changed() end
end

--- One at a time (creating a prop waits for its model); a request in the middle runs again at the end.
local function sync()
    if syncing then
        again = true
        return
    end
    syncing = true
    repeat
        again = false
        local ok, err = pcall(syncNow)
        if not ok then print('[norte_gunracks] ' .. tostring(err)) end
    until not again
    syncing = false
end

CreateThread(function()
    while true do
        sync()
        Wait(next(list()) and 1500 or 5000)
    end
end)

AddStateBagChangeHandler('norte_gunracks_placed', 'global', function()
    SetTimeout(0, sync)
end)

-- ===================================================================================================
-- /gunrack: placing
-- ===================================================================================================

local function camDirection()
    local rot = GetFinalRenderedCamRot(2)
    local rx, rz = math.rad(rot.x), math.rad(rot.z)
    return vector3(-math.sin(rz) * math.abs(math.cos(rx)), math.cos(rz) * math.abs(math.cos(rx)), math.sin(rx))
end

local function aim(reach, ignore)
    local from = GetFinalRenderedCamCoord()
    local to = from + camDirection() * reach
    local probe = StartExpensiveSynchronousShapeTestLosProbe(from.x, from.y, from.z, to.x, to.y, to.z, 1 | 16,
        ignore or PlayerPedId(), 7)
    local _, hit, coords = GetShapeTestResult(probe)
    if hit ~= 1 then return nil end
    return coords
end

--- The 12 edges of the model's bounding box.
local function drawBox(ent)
    local mn, mx = GetModelDimensions(GetEntityModel(ent))
    local c = {}
    for i, v in ipairs({
        vector3(mn.x, mn.y, mn.z), vector3(mx.x, mn.y, mn.z), vector3(mx.x, mx.y, mn.z), vector3(mn.x, mx.y, mn.z),
        vector3(mn.x, mn.y, mx.z), vector3(mx.x, mn.y, mx.z), vector3(mx.x, mx.y, mx.z), vector3(mn.x, mx.y, mx.z),
    }) do
        c[i] = GetOffsetFromEntityInWorldCoords(ent, v.x, v.y, v.z)
    end
    for _, e in ipairs({ { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 },
                         { 1, 5 }, { 2, 6 }, { 3, 7 }, { 4, 8 } }) do
        local a, b = c[e[1]], c[e[2]]
        DrawLine(a.x, a.y, a.z, b.x, b.y, b.z, 149, 184, 206, 200)
    end
end

--- A model picked in a dialog, or nil.
local function pickModel()
    local options = {}
    for _, m in ipairs(GunRacks.Models) do
        local t = GunRacks.Type(m)
        options[#options + 1] = { label = ('%s (%s, %d slots)'):format(t.label or m, m, t.slotCount), value = m }
    end
    local values = Whip.core:Input('Place gun rack', {
        { type = 'select', label = 'Model', options = options, default = options[1] and options[1].value, required = true },
    })
    local model = type(values) == 'table' and values[1] or nil
    return GunRacks.Type(model) and model or nil
end

local function signed32(n)
    n = math.tointeger(n) or 0
    if n > 0x7FFFFFFF then n = n - 0x100000000 end
    return n
end

local function place(model)
    local hash = joaat(model)
    if not loadModel(hash) then
        Whip.core:Notify(('Model %s did not load'):format(model), 'error')
        return
    end
    local me = GetEntityCoords(PlayerPedId())
    local ghost = CreateObjectNoOffset(hash, me.x, me.y, me.z - 10.0, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    if not ghost or ghost == 0 then return end
    SetEntityAlpha(ghost, 150, false)
    SetEntityCollision(ghost, false, false)
    FreezeEntityPosition(ghost, true)

    local mn = GetModelDimensions(hash)
    local heading = (GetEntityHeading(PlayerPedId()) + 180.0) % 360.0   -- facing the player
    local lift, pos, ok = 0.0, nil, false

    Whip.core:BlockControls('norte_gunracks_place', {
        controls = { 38, 177, 14, 15, 16, 17, 10, 11, 24, 25, 37, 44, 140, 141, 142, 199, 200 },
        mode = true,
    })
    Whip.core:ShowText(HINT, { position = 'bottom', icon = 'place' })

    while placing do
        if IsEntityDead(PlayerPedId()) then break end
        local turn = IsDisabledControlPressed(0, KEYS.fine) and P.TurnFine or P.TurnStep
        if IsDisabledControlJustPressed(0, KEYS.turnA) then heading = (heading + turn) % 360.0 end
        if IsDisabledControlJustPressed(0, KEYS.turnB) then heading = (heading - turn) % 360.0 end
        if IsDisabledControlJustPressed(0, KEYS.liftUp) then lift = lift + P.LiftStep end
        if IsDisabledControlJustPressed(0, KEYS.liftDown) then lift = lift - P.LiftStep end

        local hit = aim(P.Reach, ghost)
        if hit then
            pos = vector3(hit.x, hit.y, hit.z - mn.z + lift)   -- the bottom of the box rests on the point hit
            SetEntityCoordsNoOffset(ghost, pos.x, pos.y, pos.z, false, false, false)
            SetEntityHeading(ghost, heading)
            drawBox(ghost)
        end

        if IsDisabledControlJustPressed(0, KEYS.place) then
            if pos then
                ok = true
                break
            end
            Whip.core:Notify('Aim at the floor or a wall', 'error')
        end
        if IsDisabledControlJustPressed(0, KEYS.cancel) then break end
        Wait(0)
    end

    deleteEntity(ghost)
    Whip.core:HideText()
    Whip.core:UnblockControls('norte_gunracks_place')
    changed()   -- the ghost left rack prompts along its path
    if not ok then return end

    local ped = PlayerPedId()
    local room = GetInteriorFromEntity(ped) ~= 0 and signed32(GetRoomKeyFromEntity(ped)) or 0
    local id, why = Whip.core:Callback('norte_gunracks:place:add', model, pos.x, pos.y, pos.z, heading, room)
    if id then
        Whip.core:Notify(('Rack #%s placed'):format(tostring(id)), 'success')
    else
        Whip.core:Notify(why or 'Could not place the rack', 'error')
    end
end

RegisterNetEvent('norte_gunracks:place:start', function(model)
    if placing then return end
    placing = true
    CreateThread(function()
        local ok, err = pcall(function()
            local m = (type(model) == 'string' and GunRacks.Type(model)) and model or pickModel()
            if m then place(m) end
        end)
        if not ok then
            print('[norte_gunracks] ' .. tostring(err))
            Whip.core:HideText()
            Whip.core:UnblockControls('norte_gunracks_place')
        end
        placing = false
    end)
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    placing = false
    for _, ent in pairs(spawned) do deleteEntity(ent) end
end)
