-- norte_gunracks — servidor
--
-- Guardar: a arma sai do bolso do jogador para o lugar escolhido do contentor do armário, num só StoreMove (o número
-- de série, as balas e os acessórios vão com ela). Tirar: o caminho inverso, para onde couber nos bolsos.
-- O servidor confirma o modelo, a distância ao armário, a arma, o lugar e as regras de shared/racks.lua antes de mexer
-- em nada, e um armário só faz uma mudança de cada vez.
--
-- Os armários com portas (doors em data/props.lua) só deixam guardar e tirar com as portas abertas. O servidor guarda
-- se cada um está aberto e avisa todos os jogos. Nos cofres (code = true) as portas só abrem com o código, que fica
-- num KVP do recurso, em hash: quem o abre pela primeira vez escolhe o código, e com a porta aberta pode mudá-lo. Os
-- de autoClose fecham sozinhos Config.Doors.AutoCloseSeconds depois da última mudança.
--
-- Os mapas não existem no servidor: o armário é o modelo e a posição que o jogo do jogador diz, e só conta com ele
-- ao pé dela. Um modelo mentido dá outra chave, e com ela outro contentor, vazio.

local LIMIT = 20000.0
local Doors = Config.Doors
local Code = Config.Code

local racks = {}      -- [chave] = { cid = containerId|false, items = { [lugar] = { item } } }
local busy = {}       -- [chave] = true enquanto uma mudança corre
local doorState = {}  -- [chave] = { open = bool, auto = bool, closeAt = ms|nil }
local tries = {}      -- [charId] = { n, untilAt }
local allowedAll = GunRacks.AllAllowedItems()

local function nearRack(source, x, y, z)
    local ped = GetPlayerPed(source)
    if not ped or ped == 0 then return false end
    return #(GetEntityCoords(ped) - vector3(x, y, z)) <= Config.Reach + 1.0
end

--- O que o contentor tem, como o armário o mostra: { [lugar] = { item, attachments?, magazine?, tint? } }.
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

--- O armário em memória, lido do contentor na primeira vez.
local function loadRack(key)
    local rack = racks[key]
    if rack then return rack end
    local def = exports.whip_core:GetContainer({ key = Config.ContainerPrefix .. key })
    rack = { cid = def and def.containerId or false, items = {} }
    if rack.cid then rack.items = readItems(rack.cid) end
    racks[key] = racks[key] or rack
    return racks[key]
end

--- O contentor do armário: criado na primeira arma guardada, trancado e sem prop (ninguém o abre com E).
--- CreateContainer com a chave, e não EnsureContainer: só o CreateContainer aceita prop = false, e sem isso o
--- whip_core punha uma caixa de cartão no sítio do armário. O busy do armário impede dois ao mesmo tempo.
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

--- O armário mudou: todos os jogos que o têm por perto voltam a desenhar as armas.
local function broadcast(key)
    TriggerClientEvent('norte_gunracks:update', -1, key, racks[key] and racks[key].items or {})
end

-- ===================================================================================================
-- Portas e código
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

--- Mexer no cofre adia o fecho automático.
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
-- Para server/placement.lua: tirar um armário colocado
-- ===================================================================================================

GunRacks.Server = {}

--- As armas que o armário com esta chave tem (lidas do contentor agora).
function GunRacks.Server.CountItems(key)
    local rack = loadRack(key)
    if not rack.cid then return 0 end
    rack.items = readItems(rack.cid)
    local n = 0
    for _ in pairs(rack.items) do n = n + 1 end
    return n
end

--- Esquece um armário vazio: apaga o contentor e o código. false, porquê se ainda tem armas ou está ocupado.
function GunRacks.Server.Forget(key)
    if busy[key] then return false, 'O armário está ocupado, tenta outra vez' end
    if GunRacks.Server.CountItems(key) > 0 then return false, 'Esvazia o armário primeiro' end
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
-- Declarações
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
    -- O que um armário tem, para o desenhar. Pedido quando o prop aparece perto do jogador.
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

    -- Guardar a arma de um bolso no lugar escolhido.
    Whip.core:SecureCallback('norte_gunracks:store', {
        rateLimit = 800,
        params = params(
            { 'slot', 'id', 1, MAX_SLOTS },
            { 'weapon', 'slot', { item = allowedAll } }
        ),
    }, function(source, player, model, x, y, z, slot, weapon)
        if not nearRack(source, x, y, z) then return false, 'Chega-te ao armário' end

        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)
        if t.doors and not isOpen(key) then return false, t.code and 'O cofre está fechado' or 'Abre as portas primeiro' end
        if slot > t.slotCount then return false, 'Esse lugar não existe' end
        if busy[key] then return false, 'O armário está ocupado, tenta outra vez' end
        busy[key] = true

        local ok, result, reason = pcall(function()
            local cid, why = ensureContainer(model, key, x, y, z)
            if not cid then return false, why or 'Não foi possível abrir o armário' end
            if not exports.whip_core:IsSessionCurrent(source, player.session) then return false end

            local rack = racks[key]
            rack.items = readItems(cid)
            local can, cannot = GunRacks.CanUseSlot(model, weapon.item, slot, rack.items)
            if not can then return false, cannot end

            local moved, err = exports.whip_core:StoreMove(weapon.addr, { kind = 'container', id = cid, slot = slot },
                { reason = 'norte_gunracks: guardada no armário' })
            if not moved then return false, err or 'Não foi possível guardar a arma' end

            rack.items = readItems(cid)
            broadcast(key)
            return true
        end)

        busy[key] = nil
        if t.doors then touch(key) end
        if not ok then
            print('[norte_gunracks] ' .. tostring(result))
            return false, 'Erro ao guardar a arma'
        end
        return result, reason
    end)

    -- Tirar a arma de um lugar para os bolsos.
    Whip.core:SecureCallback('norte_gunracks:take', {
        rateLimit = 800,
        params = params({ 'slot', 'id', 1, MAX_SLOTS }),
    }, function(source, player, model, x, y, z, slot)
        if not nearRack(source, x, y, z) then return false, 'Chega-te ao armário' end

        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)
        if t.doors and not isOpen(key) then return false, t.code and 'O cofre está fechado' or 'Abre as portas primeiro' end
        if busy[key] then return false, 'O armário está ocupado, tenta outra vez' end
        busy[key] = true

        local ok, result, reason = pcall(function()
            local rack = loadRack(key)
            if not rack.cid then return false, 'Esse lugar está vazio' end
            rack.items = readItems(rack.cid)
            if not rack.items[slot] then
                broadcast(key)
                return false, 'Esse lugar está vazio'
            end
            if not exports.whip_core:IsSessionCurrent(source, player.session) then return false end

            local moved, err = exports.whip_core:StoreMove({ kind = 'container', id = rack.cid, slot = slot },
                { kind = 'player', id = source, sub = 'player' }, { reason = 'norte_gunracks: tirada do armário' })
            if not moved then return false, err or 'Não tens espaço nos bolsos' end

            rack.items = readItems(rack.cid)
            broadcast(key)
            return true
        end)

        busy[key] = nil
        if t.doors then touch(key) end
        if not ok then
            print('[norte_gunracks] ' .. tostring(result))
            return false, 'Erro ao tirar a arma'
        end
        return result, reason
    end)

    -- As portas: abrir (com o código no cofre), fechar, definir o código (o primeiro) e mudá-lo (com a porta aberta).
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
        if not nearRack(source, x, y, z) then return false, 'Chega-te ao armário' end
        if not player or not player.charId then return false, 'A personagem não está carregada' end
        local t = GunRacks.Type(model)
        local key = GunRacks.RackKey(model, x, y, z)

        if action == 'close' then
            if isOpen(key) then setOpen(key, false) end
            return true
        end

        if not t.code then
            if action ~= 'open' then return false, 'Este armário não tem código' end
            if not isOpen(key) then setOpen(key, true, t.autoClose) end
            return true
        end

        if action == 'setcode' then
            if hasCode(key) and not isOpen(key) then return false, 'Abre o cofre para mudar o código' end
            if not validCode(code) then
                return false, ('O código tem de ter %d a %d algarismos'):format(Code.Min, Code.Max)
            end
            SetResourceKvp(codeKvp(key), codeHash(key, code))
            if not isOpen(key) then setOpen(key, true, t.autoClose) else touch(key) end
            return true
        end

        -- open
        if isOpen(key) then return true end
        if not hasCode(key) then return false, 'nocode' end
        if lockedOut(player.charId) then return false, 'Erraste o código demasiadas vezes, espera um pouco' end
        if not validCode(code) or GetResourceKvpString(codeKvp(key)) ~= codeHash(key, code) then
            wrongCode(player.charId)
            return false, 'Código errado'
        end
        tries[player.charId] = nil
        setOpen(key, true, t.autoClose)
        return true
    end)
end)
