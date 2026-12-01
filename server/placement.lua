-- norte_gunracks — armários colocados pelo staff (servidor)
--
-- /gunrack [modelo]     pousa um armário (o jogo mostra-o transparente; E pousa)
-- /gunrack remover      tira o armário colocado mais perto (só vazio)
--
-- A lista fica num KVP do recurso (JSON) e vai para os jogos em GlobalState.norte_gunracks_placed. Cada jogo cria os
-- props perto dele (client/placement.lua); o resto (guardar, tirar, portas) é igual a um armário de um mapa.

if not Config.Placement.Enabled then return end

local P = Config.Placement
local KVP = 'placed'
local LIMIT = 20000.0

local placed = {}     -- [id] = { id, model, x, y, z, h, room }
local nextId = 1

-- Os modelos que se podem pousar: os corpos (as portas não), e o prop_cs_gunrack se estiver ligado.
local models = {}
for _, m in ipairs(GunRacks.Models) do models[#models + 1] = m end

local function publish()
    local list = {}
    for _, p in pairs(placed) do list[#list + 1] = p end
    table.sort(list, function(a, b) return a.id < b.id end)
    GlobalState.norte_gunracks_placed = list
end

local function save()
    local list = {}
    for _, p in pairs(placed) do list[#list + 1] = p end
    SetResourceKvp(KVP, json.encode(list))
    publish()
end

do
    local raw = GetResourceKvpString(KVP)
    local ok, list = pcall(json.decode, raw or '[]')
    if ok and type(list) == 'table' then
        for _, p in ipairs(list) do
            if type(p) == 'table' and GunRacks.Type(p.model) and tonumber(p.id) then
                p.id = math.tointeger(tonumber(p.id))
                placed[p.id] = p
                nextId = math.max(nextId, p.id + 1)
            end
        end
    end
    publish()
end

local function round(n, d)
    local m = 10 ^ d
    return math.floor(n * m + 0.5) / m
end

local function count()
    local n = 0
    for _ in pairs(placed) do n = n + 1 end
    return n
end

Whip.register(function()
    Whip.core:SecureCallback('norte_gunracks:place:add', {
        ace = P.Ace,
        rateLimit = 1000,
        params = {
            { 'model', 'enum', models },
            { 'x', 'number', -LIMIT, LIMIT },
            { 'y', 'number', -LIMIT, LIMIT },
            { 'z', 'number', -LIMIT, LIMIT },
            { 'h', 'number', 0, 360 },
            { 'room', 'int', -2147483648, 2147483647 },
        },
    }, function(source, _, model, x, y, z, h, room)
        local ped = GetPlayerPed(source)
        if #(GetEntityCoords(ped) - vector3(x, y, z)) > P.Reach + 10.0 then return false, 'Estás longe demais' end
        if count() >= P.MaxPlaced then return false, 'Há armários colocados a mais' end

        local p = { id = nextId, model = model, x = round(x, 3), y = round(y, 3), z = round(z, 3), h = round(h, 2),
                    room = room ~= 0 and room or nil }
        local key = GunRacks.RackKey(model, p.x, p.y, p.z)
        for _, other in pairs(placed) do
            if GunRacks.RackKey(other.model, other.x, other.y, other.z) == key then
                return false, 'Já há um armário igual nesse sítio'
            end
        end
        nextId = nextId + 1
        placed[p.id] = p
        save()
        print(('[norte_gunracks] %s colocou %s #%d em %.2f %.2f %.2f'):format(GetPlayerName(source), model, p.id, p.x, p.y, p.z))
        return p.id
    end)
end)

-- /gunrack [modelo] e /gunrack remover
Whip.command('gunrack', { ace = P.Ace }, function(source, args)
    local sub = args[1]
    if sub == 'remover' or sub == 'remove' then
        local me = GetEntityCoords(GetPlayerPed(source))
        local best, bestDist = nil, P.RemoveRadius
        for _, p in pairs(placed) do
            local d = #(me - vector3(p.x, p.y, p.z))
            if d <= bestDist then best, bestDist = p, d end
        end
        if not best then
            exports.whip_core:NotifyPlayer(source, 'Não há nenhum armário colocado aqui perto', 'error')
            return
        end
        local ok, why = GunRacks.Server.Forget(GunRacks.RackKey(best.model, best.x, best.y, best.z))
        if not ok then
            exports.whip_core:NotifyPlayer(source, why or 'Não foi possível tirar o armário', 'error')
            return
        end
        placed[best.id] = nil
        save()
        exports.whip_core:NotifyPlayer(source, ('Armário #%d tirado'):format(best.id), 'success')
        return
    end

    if sub and not GunRacks.Type(sub) then
        exports.whip_core:NotifyPlayer(source, ('Modelo desconhecido: %s'):format(sub), 'error')
        return
    end
    TriggerClientEvent('norte_gunracks:place:start', source, sub)
end)
