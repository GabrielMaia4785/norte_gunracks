-- norte_gunracks — as regras dos lugares (os dois lados)
--
-- Há vários modelos de armário: o prop_cs_gunrack do GTA (data/prop_cs_gunrack.lua) e os 7 props deste recurso
-- (racks de parede, rack de chão, armários e os cofres, data/props.lua). Cada armário no mundo é identificado pelo
-- modelo e pela posição do prop, arredondada ao decímetro: o mesmo prop dá a mesma chave em todos os jogos e no
-- servidor. O conteúdo vive num contentor do whip_core (Config.ContainerPrefix .. chave), trancado e sem prop, que
-- só este recurso enche e esvazia.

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
        doors = d.doors,              -- { { model, hinge, open } } ou nil
        code = d.code == true,        -- as portas só abrem com código
        autoClose = d.autoClose == true,
    }
end

GunRacks.Models = {}
for model in pairs(GunRacks.Types) do GunRacks.Models[#GunRacks.Models + 1] = model end
table.sort(GunRacks.Models)

--- O tipo de arma de um lugar ('longa', 'smg', 'pistola'), ou nil no prop_cs_gunrack.
function GunRacks.SlotClass(model, slot)
    local t = GunRacks.Types[model]
    return t and t.class and t.class[slot] or nil
end

--- O tipo de armário de um modelo, ou nil.
---@param model string
function GunRacks.Type(model)
    return GunRacks.Types[model]
end

--- A chave de um armário a partir do modelo e da posição do prop.
---@return string
function GunRacks.RackKey(model, x, y, z)
    local function r(n) return math.floor(n * 10 + 0.5) end
    return ('%s:%d_%d_%d'):format(model, r(x), r(y), r(z))
end

function GunRacks.SlotCount(model)
    local t = GunRacks.Types[model]
    return t and t.slotCount or 0
end

--- O encaixe de uma arma num lugar: { offset, rot, on?, span? }, ou nil se a arma não tem esse lugar neste armário.
function GunRacks.SlotFor(model, weapon, slot)
    local t = GunRacks.Types[model]
    local list = t and t.weapons[weapon]
    return list and list[slot] or nil
end

function GunRacks.Fits(model, weapon)
    local t = GunRacks.Types[model]
    return t ~= nil and t.weapons[weapon] ~= nil
end

--- As armas que um armário aceita, para o allowedItems do contentor.
function GunRacks.AllowedItems(model)
    local out = {}
    local t = GunRacks.Types[model]
    if not t then return out end
    for key in pairs(t.weapons) do out[#out + 1] = key end
    table.sort(out)
    return out
end

--- Todas as armas que algum armário aceita (para validar o pedido antes de saber o modelo).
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

--- Pode esta arma ir para este lugar, com o armário assim? `occupied` é { [lugar] = { item } }.
--- As armas largas pedem lugares vazios ao lado, no mesmo grupo (a mesma fila); algumas não cabem em certos lugares
--- (as pontas), e cada lugar só aceita as armas que lá foram medidas.
---@return boolean ok
---@return string|nil why
function GunRacks.CanUseSlot(model, weapon, slot, occupied)
    local t = GunRacks.Types[model]
    if not t then return false, 'Isto não é um armário' end
    if not t.weapons[weapon] then return false, 'Esta arma não cabe neste armário' end
    if math.type(slot) ~= 'integer' or slot < 1 or slot > t.slotCount then return false, 'Esse lugar não existe' end
    if occupied[slot] then return false, 'Esse lugar está ocupado' end
    if not t.weapons[weapon][slot] then return false, 'Esta arma não cabe nesse lugar' end

    for _, s in ipairs(t.blockedSlots[weapon] or {}) do
        if s == slot then return false, 'Esta arma não cabe nesse lugar' end
    end

    -- Os props: cada lugar medido tem o espaço da arma ao longo da fila (span); duas armas do mesmo grupo só não
    -- ficam juntas se esses espaços se sobrepõem mais do que Config.SpanTolerance. O prop_cs_gunrack usa o passo
    -- mínimo de data/prop_cs_gunrack.lua.
    local mine = t.weapons[weapon][slot]
    local steps = t.minimumSlotStep
    for other, entry in pairs(occupied) do
        if t.group[other] == t.group[slot] then
            local theirs = t.weapons[entry.item] and t.weapons[entry.item][other]
            if mine.span and theirs and theirs.span then
                local lo = math.max(math.min(mine.span.x, mine.span.y), math.min(theirs.span.x, theirs.span.y))
                local hi = math.min(math.max(mine.span.x, mine.span.y), math.max(theirs.span.x, theirs.span.y))
                if hi - lo > Config.SpanTolerance then return false, 'Fica encostada a outra arma' end
            else
                local need = math.max(steps[weapon] or 1, steps[entry.item] or 1)
                if math.abs(other - slot) < need then return false, 'Fica encostada a outra arma' end
            end
        end
    end
    return true
end

--- O nome e o modelo de uma arma do whip_gunny.
function GunRacks.WeaponInfo(weapon)
    local w = GunRacks.Gunny.Weapons[weapon]
    if not w then return nil end
    return { label = w.label or weapon, prop = w.prop }
end

--- Cabem todas estas armas juntas neste armário ({ 'gunny_x', ... }), com as regras dos lugares? Para outros
--- recursos (ex.: um cacifo de polícia antes de deixar comprar mais uma). Arruma primeiro as que têm menos lugares.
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
