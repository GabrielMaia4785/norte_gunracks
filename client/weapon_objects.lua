-- norte_gunracks — weapons with their components (client)
--
-- A weapon seen outside the hand (on a rack) with what is mounted on it: attachments, magazine and tint. It is a GTA
-- weapon object (CreateWeaponObject), which accepts components. On GTA V Enhanced, deleting these objects sometimes
-- crashes the game (citizenfx/rfc #495), so they are never deleted: they are hidden and reused (the pool).
--
-- What a weapon looks like comes from GunRacks.WeaponLooks (shared/looks.lua): { item, attachments, magazine, tint }.

GunRacks.WeaponObject = {}
local WO = GunRacks.WeaponObject

local pool = {}   -- [weapon hash] = { free, hidden objects }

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

local function hashOf(weapon)
    local w = GunRacks.Gunny.Weapons[weapon]
    return w and w.hash
end

--- Every component the weapon can have (attachments and magazines), to strip it before it goes back to the pool.
function WO.AllComponents(weapon)
    local out = {}
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w then return out end
    if w.defaultClipComponent then out[#out + 1] = w.defaultClipComponent end
    for _, mag in ipairs(w.compatibleMags or {}) do
        local m = GunRacks.Gunny.Magazines and GunRacks.Gunny.Magazines[mag]
        if m and m.component then out[#out + 1] = m.component end
    end
    for _, kinds in pairs((GunRacks.Gunny.WeaponAttachments or {})[weapon] or {}) do
        for _, comp in pairs(kinds) do out[#out + 1] = comp end
    end
    return out
end

function WO.GiveComponent(obj, comp)
    if not comp or comp == 0 then return end
    local model = GetWeaponComponentTypeModel(comp)
    local loaded = model and model ~= 0 and loadModel(model)
    GiveWeaponComponentToWeaponObject(obj, comp)
    if loaded then SetModelAsNoLongerNeeded(model) end
end

--- Is the weapon's GTA model the gunny prop the slots were measured on? If not (the Assault Rifle uses the
--- whip_gunprop_assaultrifle prop), the weapon object would sit off: the plain prop is used instead, without components.
function WO.SameModel(weapon, prop)
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w or not w.hash or not prop then return false end
    return (GetWeapontypeModel(w.hash) & 0xFFFFFFFF) == (joaat(prop) & 0xFFFFFFFF)
end

--- A weapon object from the pool, or a new one, already visible at `at`. nil if GTA did not make it.
function WO.Take(weapon, at)
    local hash = hashOf(weapon)
    if not hash then return nil end
    local list = pool[hash]
    local obj = list and table.remove(list)
    if obj and DoesEntityExist(obj) then
        SetEntityVisible(obj, true, false)
        return obj
    end
    RequestWeaponAsset(hash, 31, 0)
    local limit = GetGameTimer() + 5000
    while not HasWeaponAssetLoaded(hash) do
        if GetGameTimer() > limit then return nil end
        Wait(10)
    end
    obj = CreateWeaponObject(hash, 1, at.x, at.y, at.z, true, 1.0, 0)
    if not obj or obj == 0 then return nil end
    SetEntityCollision(obj, false, false)
    return obj
end

--- Back to the pool: detached, stripped and hidden.
function WO.Release(obj, weapon)
    if not obj or not DoesEntityExist(obj) then return end
    DetachEntity(obj, false, false)
    for _, comp in ipairs(WO.AllComponents(weapon)) do
        if HasWeaponGotWeaponComponent(obj, comp) then RemoveWeaponComponentFromWeaponObject(obj, comp) end
    end
    SetWeaponObjectTintIndex(obj, 0)
    SetEntityVisible(obj, false, false)
    local hash = hashOf(weapon)
    if not hash then return end
    pool[hash] = pool[hash] or {}
    table.insert(pool[hash], obj)
end

--- Dresses the object as the weapon is: its magazine (none without one), the mounted attachments and the tint.
---@param look table { item, attachments?, magazine?, tint? }
function WO.Dress(obj, look)
    local weapon = look.item
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w then return end
    if w.compatibleMags and #w.compatibleMags > 0 then
        for _, comp in ipairs(WO.AllComponents(weapon)) do
            if HasWeaponGotWeaponComponent(obj, comp) then RemoveWeaponComponentFromWeaponObject(obj, comp) end
        end
        if look.magazine then
            local m = GunRacks.Gunny.Magazines and GunRacks.Gunny.Magazines[look.magazine]
            WO.GiveComponent(obj, (m and m.component) or w.defaultClipComponent)
        end
    end
    for category, attItem in pairs(look.attachments or {}) do
        local a = GunRacks.Gunny.Attachments and GunRacks.Gunny.Attachments[attItem]
        local kinds = a and (GunRacks.Gunny.WeaponAttachments or {})[weapon]
        local comp = kinds and kinds[category] and kinds[category][a.tier]
        WO.GiveComponent(obj, comp)
    end
    SetWeaponObjectTintIndex(obj, look.tint or 0)
end

--- A string that changes when the look changes (to know when to dress again).
function WO.LookKey(look)
    if type(look) ~= 'table' then return '' end
    local parts = {}
    for k, v in pairs(look.attachments or {}) do parts[#parts + 1] = tostring(k) .. '=' .. tostring(v) end
    table.sort(parts)
    return ('%s|%s|%s'):format(tostring(look.magazine), tostring(look.tint), table.concat(parts, ','))
end

-- On resource stop there is no way to keep them: the hidden weapon objects go too.
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, list in pairs(pool) do
        for _, obj in ipairs(list) do
            if DoesEntityExist(obj) then
                SetEntityAsMissionEntity(obj, true, true)
                DeleteObject(obj)
            end
        end
    end
end)
