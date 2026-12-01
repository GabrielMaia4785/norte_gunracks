-- norte_gunracks — armas com as peças (cliente)
--
-- Uma arma vista fora da mão (no armário, no corpo) com o que tem montado: acessórios, carregador e pintura. É um
-- objeto de arma do GTA (CreateWeaponObject), que aceita peças. No GTA V Enhanced, apagar estes objetos algumas vezes
-- rebenta o jogo (citizenfx/rfc #495, o mesmo aviso da bancada do gunny): por isso não se apagam, escondem-se e
-- voltam a ser usados (o monte).
--
-- O que se vê de uma arma vem de GunRacks.WeaponLooks (shared/looks.lua): { item, attachments, magazine, tint }.

GunRacks.WeaponObject = {}
local WO = GunRacks.WeaponObject

local pool = {}   -- [hash da arma] = { objetos livres, escondidos }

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

--- Todas as peças que a arma pode ter (acessórios e carregadores), para a limpar antes de voltar ao monte.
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

--- O modelo do GTA da arma é o prop do gunny (onde se mediram os lugares)? Se não é (a Assault Rifle usa o prop
--- whip_gunprop_assaultrifle), o objeto de arma ficava desviado: usa-se o prop simples, sem peças.
function WO.SameModel(weapon, prop)
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w or not w.hash or not prop then return false end
    return (GetWeapontypeModel(w.hash) & 0xFFFFFFFF) == (joaat(prop) & 0xFFFFFFFF)
end

--- Um objeto de arma do monte, ou um novo, já visível em `at`. nil se o GTA não o fez.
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

--- De volta ao monte: solta, sem peças e escondida.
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

--- Veste o objeto como a arma está: o carregador que tem (sem carregador, nenhum), os acessórios montados e a pintura.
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

--- Um texto que muda quando o que se vê muda (para saber quando vestir outra vez).
function WO.LookKey(look)
    if type(look) ~= 'table' then return '' end
    local parts = {}
    for k, v in pairs(look.attachments or {}) do parts[#parts + 1] = tostring(k) .. '=' .. tostring(v) end
    table.sort(parts)
    return ('%s|%s|%s'):format(tostring(look.magazine), tostring(look.tint), table.concat(parts, ','))
end

-- Ao parar o recurso não há como os guardar: os objetos de arma escondidos também vão.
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
