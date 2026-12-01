-- norte_gunracks — server
--
-- Store: the weapon moves from the player's pockets to the chosen slot of the rack's container in a single StoreMove
-- (serial number, rounds and attachments go with it). Take: the reverse, to wherever it fits in the pockets.
-- The server checks the model, the distance to the rack, the weapon, the slot and the rules in shared/racks.lua
-- before touching anything, and a rack runs only one change at a time.
--
-- Racks with doors (doors in data/props.lua) only allow storing and taking while open. The server keeps whether
-- each one is open and tells every client. Safes (code = true) only open with their code, kept in a resource KVP as
-- a hash: the first player to open one chooses the code, and can change it while the door is open. Racks with
-- autoClose close by themselves Config.Doors.AutoCloseSeconds after the last change.
--
-- The server has no map: a rack is the model and position the player's client reports, and it only counts with the
-- player standing next to it. A faked model gives another key, and with it another, empty container.

local LIMIT = 20000.0
local Doors = Config.Doors
local Code = Config.Code

local racks = {}      -- [key] = { cid = containerId|false, items = { [slot] = { item } } }
local busy = {}       -- [key] = true while a change runs
local doorState = {}  -- [key] = { open = bool, auto = bool, closeAt = ms|nil }
local tries = {}      -- [charId] = { n, untilAt }
local allowedAll = GunRacks.AllAllowedItems()

local function nearRack(source, x, y, z)
    local ped = GetPlayerPed(source)
    if not ped or ped == 0 then return false end
    return #(GetEntityCoords(ped) - vector3(x, y, z)) <= Config.Reach + 1.0
end

--- What the container holds, as the rack shows it: { [slot] = { item, attachments?, magazine?, tint? } }.
local function readItems(cid)
    local contents = exports.whip_core:StoreRead({ kind = 'container', id = cid })
    local items = {}
    if type(contents) == 'table' and type(contents.items) == 'table' then
        for slot, s in pairs(contents.items) do
            local n = math.tointeger(tonumber(slot))
            if n and type(s) == 'table' and s.item then
                local attachments, magazine, tint = GunRacks.WeaponLooks(s.metadata)
                items[n] = { item = s.item, attachments = attachments, magazine = magazine, tint = tint }
            end
        end
    end
    return items
end

--- The rack in memory, read from its container the first time.
local function loadRack(key)
    local rack = racks[key]
    if rack then return rack end
    local def = exports.whip_core:GetContainer({ key = Config.ContainerPrefix .. key })
    rack = { cid = def and def.containerId or false, items = {} }
    if rack.cid then rack.items = readItems(rack.cid) end
    racks[key] = racks[key] or rack
    return racks[key]
end

--- The rack's container: created with the first stored weapon, locked and without a prop (nobody opens it with E).
--- CreateContainer with a key rather than EnsureContainer: only CreateContainer accepts prop = false, and without it
--- whip_core would put a cardboard box where the rack is. The rack's busy flag prevents two at once.
local function ensureContainer(model, key, x, y, z)
    local rack = loadRack(key)
    if rack.cid then return rack.cid end
    local t = GunRacks.Type(model)
    local def, why = exports.whip_core:CreateContainer({
        key = Config.ContainerPrefix .. key,
        x = x, y = y, z = z,
        name = t.label or Config.ContainerName,
        type = 'stash',
        slots = t.slotCount,
        maxWeight = 200.0,
        locked = true,
        prop = false,
        allowedItems = GunRacks.AllowedItems(model),
    })
    if not def then return false, why end
    rack.cid = def.containerId
    return rack.cid
end

--- The rack changed: every client that has it nearby redraws its weapons.
local function broadcast(key)
    TriggerClientEvent('norte_gunracks:update', -1, key, racks[key] and racks[key].items or {})
end

-- ===================================================================================================
-- Doors and codes
-- ===================================================================================================

local function codeKvp(key) return 'safe:' .. key end

local function codeHash(key, code)
    return tostring(GetHashKey('norte_gunracks_safe|' .. key .. '|' .. code))
end

local function hasCode(key)
    local v = GetResourceKvpString(codeKvp(key))
    return v ~= nil and v ~= ''
end

local function isOpen(key)
    local s = doorState[key]
    return s ~= nil and s.open == true
end

local function setOpen(key, open, auto)
    local s = doorState[key] or {}
    doorState[key] = s
    s.open = open
    s.auto = auto == true
    s.closeAt = (open and s.auto) and (GetGameTimer() + Doors.AutoCloseSeconds * 1000) or nil
    TriggerClientEvent('norte_gunracks:door', -1, key, open)
end

--- Using a safe postpones its auto-close.
local function touch(key)
    local s = doorState[key]
    if s and s.open and s.auto then s.closeAt = GetGameTimer() + Doors.AutoCloseSeconds * 1000 end
end

CreateThread(function()
    while true do
        local now = GetGameTimer()
        for key, s in pairs(doorState) do
            if s.open and s.closeAt and now >= s.closeAt and not busy[key] then setOpen(key, false) end
        end
        Wait(next(doorState) and 1000 or 5000)
    end
end)

local function validCode(code)
    return type(code) == 'string' and code:match('^%d+$') ~= nil and #code >= Code.Min and #code <= Code.Max
end

local function lockedOut(charId)
    local t = tries[charId]
    return t ~= nil and t.untilAt ~= nil and GetGameTimer() < t.untilAt
end

local function wrongCode(charId)
    local t = tries[charId] or { n = 0 }
    tries[charId] = t
    t.n = t.n + 1
    if t.n >= Code.MaxTries then
        t.n = 0
        t.untilAt = GetGameTimer() + Code.LockoutSeconds * 1000
    end
end

-- ===================================================================================================
-- For server/placement.lua: removing a placed rack
-- ===================================================================================================

GunRacks.Server = {}

--- How many weapons the rack with this key holds (read from its container now).
function GunRacks.Server.CountItems(key)
    local rack = loadRack(key)
    if not rack.cid then return 0 end
    rack.items = readItems(rack.cid)
    local n = 0
    for _ in pairs(rack.items) do n = n + 1 end
    return n
end

--- Forgets an empty rack: deletes its container and its code. false, why if it still holds weapons or is busy.
function GunRacks.Server.Forget(key)
    if busy[key] then return false, 'The rack is busy, try again' end
    if GunRacks.Server.CountItems(key) > 0 then return false, 'Empty the rack first' end
    local rack = racks[key]
    if rack and rack.cid then
        local ok, why = exports.whip_core:DeleteContainer(rack.cid)
        if not ok then return false, why end
    end
    racks[key] = nil
    doorState[key] = nil
    DeleteResourceKvp(codeKvp(key))
    return true
end

-- ===================================================================================================
-- Declarations
-- ===================================================================================================

local function params(...)
    local out = {
        { 'model', 'enum', GunRacks.Models },
        { 'x', 'number', -LIMIT, LIMIT },
        { 'y', 'number', -LIMIT, LIMIT },
        { 'z', 'number', -LIMIT, LIMIT },
    }
    for _, p in ipairs({ ... }) do out[#out + 1] = p end
    return out
end

local MAX_SLOTS = 0
for _, t in pairs(GunRacks.Types) do MAX_SLOTS = math.max(MAX_SLOTS, t.slotCount) end

Whip.register(function()
    -- What a rack holds, to draw it. Asked when the prop shows up near the player.
    Whip.core:SecureCallback('norte_gunracks:get', {
        rateLimit = 100,
        burst = 20,
        params = params(),
    }, function(_, _, model, x, y, z)
        local key = GunRacks.RackKey(model, x, y, z)
        local t = GunRacks.Type(model)
        return { key = key, items = loadRack(key).items, open = t.doors and isOpen(key) or nil,
                 hasCode = t.code and hasCode(key) or nil }
    end)

    -- Store the weapon from a pocket slot in the chosen rack slot.
    Whip.core:SecureCallback('norte_gunracks:store', {
        rateLimit = 800,
        params = params(
            { 'slot', 'id', 1, MAX_SLOTS },
            { 'weapon', 'slot', { item = allowedAll } }
        ),
    }, function(source, player, model, x, y, z, slot, weapon)
        if not nearRack(source, x, y, z) then return false, 'Get closer to the rack' end

        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)
        if t.doors and not isOpen(key) then return false, t.code and 'The safe is closed' or 'Open the doors first' end
        if slot > t.slotCount then return false, 'That slot does not exist' end
        if busy[key] then return false, 'The rack is busy, try again' end
        busy[key] = true

        local ok, result, reason = pcall(function()
            local cid, why = ensureContainer(model, key, x, y, z)
            if not cid then return false, why or 'Could not open the rack' end
            if not exports.whip_core:IsSessionCurrent(source, player.session) then return false end

            local rack = racks[key]
            rack.items = readItems(cid)
            local can, cannot = GunRacks.CanUseSlot(model, weapon.item, slot, rack.items)
            if not can then return false, cannot end

            local moved, err = exports.whip_core:StoreMove(weapon.addr, { kind = 'container', id = cid, slot = slot },
                { reason = 'norte_gunracks: stored in rack' })
            if not moved then return false, err or 'Could not store the weapon' end

            rack.items = readItems(cid)
            broadcast(key)
            return true
        end)

        busy[key] = nil
        if t.doors then touch(key) end
        if not ok then
            print('[norte_gunracks] ' .. tostring(result))
            return false, 'Error while storing the weapon'
        end
        return result, reason
    end)

    -- Take the weapon in a slot to the pockets.
    Whip.core:SecureCallback('norte_gunracks:take', {
        rateLimit = 800,
        params = params({ 'slot', 'id', 1, MAX_SLOTS }),
    }, function(source, player, model, x, y, z, slot)
        if not nearRack(source, x, y, z) then return false, 'Get closer to the rack' end

        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)
        if t.doors and not isOpen(key) then return false, t.code and 'The safe is closed' or 'Open the doors first' end
        if busy[key] then return false, 'The rack is busy, try again' end
        busy[key] = true

        local ok, result, reason = pcall(function()
            local rack = loadRack(key)
            if not rack.cid then return false, 'That slot is empty' end
            rack.items = readItems(rack.cid)
            if not rack.items[slot] then
                broadcast(key)
                return false, 'That slot is empty'
            end
            if not exports.whip_core:IsSessionCurrent(source, player.session) then return false end

            local moved, err = exports.whip_core:StoreMove({ kind = 'container', id = rack.cid, slot = slot },
                { kind = 'player', id = source, sub = 'player' }, { reason = 'norte_gunracks: taken from rack' })
            if not moved then return false, err or 'No room in your pockets' end

            rack.items = readItems(rack.cid)
            broadcast(key)
            return true
        end)

        busy[key] = nil
        if t.doors then touch(key) end
        if not ok then
            print('[norte_gunracks] ' .. tostring(result))
            return false, 'Error while taking the weapon'
        end
        return result, reason
    end)

    -- Doors: open (with the code on safes), close, set the code (the first one) and change it (with the door open).
    local doorModels = {}
    for model, t in pairs(GunRacks.Types) do
        if t.doors then doorModels[#doorModels + 1] = model end
    end
    table.sort(doorModels)

    Whip.core:SecureCallback('norte_gunracks:door', {
        rateLimit = 600,
        burst = 2,
        params = {
            { 'action', 'enum', { 'open', 'close', 'setcode' } },
            { 'model', 'enum', doorModels },
            { 'x', 'number', -LIMIT, LIMIT },
            { 'y', 'number', -LIMIT, LIMIT },
            { 'z', 'number', -LIMIT, LIMIT },
            { 'code', 'string', 16, '' },
        },
    }, function(source, player, action, model, x, y, z, code)
        if not nearRack(source, x, y, z) then return false, 'Get closer to the rack' end
        if not player or not player.charId then return false, 'Your character is not loaded' end
        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)

        if action == 'close' then
            if isOpen(key) then setOpen(key, false) end
            return true
        end

        if not t.code then
            if action ~= 'open' then return false, 'This rack has no code' end
            if not isOpen(key) then setOpen(key, true, t.autoClose) end
            return true
        end

        if action == 'setcode' then
            if hasCode(key) and not isOpen(key) then return false, 'Open the safe to change its code' end
            if not validCode(code) then
                return false, ('The code must have %d to %d digits'):format(Code.Min, Code.Max)
            end
            SetResourceKvp(codeKvp(key), codeHash(key, code))
            if not isOpen(key) then setOpen(key, true, t.autoClose) else touch(key) end
            return true
        end

        -- open
        if isOpen(key) then return true end
        if not hasCode(key) then return false, 'nocode' end
        if lockedOut(player.charId) then return false, 'Too many wrong codes, wait a moment' end
        if not validCode(code) or GetResourceKvpString(codeKvp(key)) ~= codeHash(key, code) then
            wrongCode(player.charId)
            return false, 'Wrong code'
        end
        tries[player.charId] = nil
        setOpen(key, true, t.autoClose)
        return true
    end)
end)
