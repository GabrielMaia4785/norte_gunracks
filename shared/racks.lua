-- norte_gunracks — slot rules (shared)
--
-- There are several rack models: GTA's prop_cs_gunrack (data/prop_cs_gunrack.lua) and this resource's 7 props (wall
-- racks, floor rack, lockers and safes, data/props.lua). Each rack in the world is identified by its model and its
-- position rounded to 10 cm: the same prop gives the same key on every client and on the server. Its contents live
-- in a whip_core container (Config.ContainerPrefix .. key), locked and without a prop, that only this resource fills
-- and empties.

GunRacks.Types = {}

if Config.UseGtaRack then
    local d = GunRacks.GtaRackSlots
    local group = {}
    for i = 1, d.slotCount or 10 do group[i] = 1 end
    GunRacks.Types[d.prop] = {
        model = d.prop,
        label = Config.ContainerName,
        slotCount = d.slotCount or 10,
        group = group,
        weapons = d.weapons,
        minimumSlotStep = d.minimumSlotStep or {},
        blockedSlots = d.blockedEdgeSlots or {},
    }
end

for model, d in pairs(GunRacks.Props) do
    GunRacks.Types[model] = {
        model = model,
        label = d.label,
        slotCount = d.slotCount,
        group = d.group,
        class = d.class,
        weapons = d.weapons,
        minimumSlotStep = d.minimumSlotStep or {},
        blockedSlots = d.blockedSlots or {},
        doors = d.doors,              -- { { model, hinge, open } } or nil
        code = d.code == true,        -- the doors only open with a code
        autoClose = d.autoClose == true,
    }
end

GunRacks.Models = {}
for model in pairs(GunRacks.Types) do GunRacks.Models[#GunRacks.Models + 1] = model end
table.sort(GunRacks.Models)

--- The weapon class of a slot ('long', 'smg', 'pistol'), or nil on prop_cs_gunrack.
function GunRacks.SlotClass(model, slot)
    local t = GunRacks.Types[model]
    return t and t.class and t.class[slot] or nil
end

--- The rack type of a model, or nil.
---@param model string
function GunRacks.Type(model)
    return GunRacks.Types[model]
end

--- A rack's key, from the prop's model and position.
---@return string
function GunRacks.RackKey(model, x, y, z)
    local function r(n) return math.floor(n * 10 + 0.5) end
    return ('%s:%d_%d_%d'):format(model, r(x), r(y), r(z))
end

function GunRacks.SlotCount(model)
    local t = GunRacks.Types[model]
    return t and t.slotCount or 0
end

--- How a weapon sits in a slot: { offset, rot, on?, span? }, or nil if that weapon has no such slot on this rack.
function GunRacks.SlotFor(model, weapon, slot)
    local t = GunRacks.Types[model]
    local list = t and t.weapons[weapon]
    return list and list[slot] or nil
end

function GunRacks.Fits(model, weapon)
    local t = GunRacks.Types[model]
    return t ~= nil and t.weapons[weapon] ~= nil
end

--- The weapons a rack accepts, for the container's allowedItems.
function GunRacks.AllowedItems(model)
    local out = {}
    local t = GunRacks.Types[model]
    if not t then return out end
    for key in pairs(t.weapons) do out[#out + 1] = key end
    table.sort(out)
    return out
end

--- Every weapon some rack accepts (to validate a request before the model is known).
function GunRacks.AllAllowedItems()
    local seen, out = {}, {}
    for _, t in pairs(GunRacks.Types) do
        for key in pairs(t.weapons) do
            if not seen[key] then
                seen[key] = true
                out[#out + 1] = key
            end
        end
    end
    table.sort(out)
    return out
end

--- Can this weapon go in this slot, with the rack as it is? `occupied` is { [slot] = { item } }.
--- Wide weapons need empty slots beside them in the same group (the same row); some do not fit certain slots (the
--- edges), and each slot only takes the weapons that were measured there.
---@return boolean ok
---@return string|nil why
function GunRacks.CanUseSlot(model, weapon, slot, occupied)
    local t = GunRacks.Types[model]
    if not t then return false, 'This is not a gun rack' end
    if not t.weapons[weapon] then return false, 'This weapon does not fit this rack' end
    if math.type(slot) ~= 'integer' or slot < 1 or slot > t.slotCount then return false, 'That slot does not exist' end
    if occupied[slot] then return false, 'That slot is taken' end
    if not t.weapons[weapon][slot] then return false, 'This weapon does not fit that slot' end

    for _, s in ipairs(t.blockedSlots[weapon] or {}) do
        if s == slot then return false, 'This weapon does not fit that slot' end
    end

    -- The props: every measured slot has the weapon's room along the row (span); two weapons in the same group can
    -- sit together only if those spans overlap by no more than Config.SpanTolerance. prop_cs_gunrack uses the
    -- minimum step from data/prop_cs_gunrack.lua.
    local mine = t.weapons[weapon][slot]
    local steps = t.minimumSlotStep
    for other, entry in pairs(occupied) do
        if t.group[other] == t.group[slot] then
            local theirs = t.weapons[entry.item] and t.weapons[entry.item][other]
            if mine.span and theirs and theirs.span then
                local lo = math.max(math.min(mine.span.x, mine.span.y), math.min(theirs.span.x, theirs.span.y))
                local hi = math.min(math.max(mine.span.x, mine.span.y), math.max(theirs.span.x, theirs.span.y))
                if hi - lo > Config.SpanTolerance then return false, 'It would touch another weapon' end
            else
                local need = math.max(steps[weapon] or 1, steps[entry.item] or 1)
                if math.abs(other - slot) < need then return false, 'It would touch another weapon' end
            end
        end
    end
    return true
end

--- A whip_gunny weapon's name and model.
function GunRacks.WeaponInfo(weapon)
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w then return nil end
    return { label = w.label or weapon, prop = w.prop }
end

--- Do all these weapons fit in this rack together ({ 'gunny_x', ... }), following the slot rules? For other
--- resources (e.g. a police locker before letting someone buy another one). Places the ones with fewest slots first.
exports('FitsInRack', function(model, items)
    local t = GunRacks.Types[model]
    if not t or type(items) ~= 'table' then return false end
    local list = {}
    for _, item in ipairs(items) do
        if not t.weapons[item] then return false end
        local n = 0
        for _ in pairs(t.weapons[item]) do n = n + 1 end
        list[#list + 1] = { item = item, n = n }
    end
    table.sort(list, function(a, b) return a.n < b.n end)
    local occupied = {}
    for _, w in ipairs(list) do
        local placed = false
        for slot = 1, t.slotCount do
            if GunRacks.CanUseSlot(model, w.item, slot, occupied) then
                occupied[slot] = { item = w.item }
                placed = true
                break
            end
        end
        if not placed then return false end
    end
    return true
end)
