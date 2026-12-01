-- norte_gunracks — cliente
--
-- Cada armário (prop_cs_gunrack e os props de data/props.lua) perto do jogador (AddAction com at.model e
-- onFound / onLost) pede ao servidor o que tem e desenha as armas guardadas, presas ao prop nos lugares do seu modelo.
-- O armário tem dois E, um de cada vez:
--   "Guardar arma", com uma arma na mão: uma cópia transparente dela mostra o lugar, as setas escolhem outro, E guarda.
--   "Tirar arma", de mãos livres: a arma escolhida sobe um pouco, as setas escolhem outra, E tira.
-- Backspace cancela os dois.
--
-- Os armários com portas (doors em data/props.lua) têm "Abrir" e "Fechar": cada porta é um objeto local preso ao corpo
-- na dobradiça, que roda quando o servidor diz que abriu ou fechou. Os lugares com on = n ficam presos à porta n e
-- rodam com ela. No cofre (code = true), "Abrir cofre" pede o código numa janela; o primeiro a abrir escolhe-o.
--
-- O whip_core identifica o ponto de um prop pela posição dele, e só o tira quando o jogador se afasta: um armário
-- que mudou de sítio ou desapareceu (um /gunrack a pousar, um prop apagado) deixava pontos repetidos. Quando isso
-- acontece, as ações voltam a ser declaradas (refreshPrompts), o que limpa os pontos e os volta a pôr nos certos.
--
-- As armas e a porta são objetos locais: cada jogo desenha os seus a partir do que o servidor diz.

-- Os armários são seguidos pela entidade, não pelo id de prop do whip_core: esse id leva o nome de cada ação e a
-- posição em que o prop foi visto, por isso muda entre ações e quando um prop criado depois ainda se está a mexer.
local Rack = GunRacks
local Doors = Config.Doors
local Code = Config.Code
local racks = {}      -- [entidade] = { entity, model, key, coords, items, objects, pooled, door?, open?, angle? }
local byKey = {}      -- [chave do armário] = entidade
local MODEL_BY_HASH = {}
for _, model in ipairs(Rack.Models) do MODEL_BY_HASH[joaat(model) & 0xFFFFFFFF] = model end
local picking = false

local KEYS = { prev = 174, next = 175, confirm = 38, cancel = 177 }   -- seta esquerda, seta direita, E, Backspace
local PICK_HINT = 'Lugar %d de %d%s  |  [←] [→] Escolher  |  [E] Guardar  |  [Backspace] Cancelar'
local TAKE_HINT = '%s · lugar %d%s  |  [←] [→] Escolher  |  [E] Tirar  |  [Backspace] Cancelar'

--- ' (SMG)' e afins, para o texto ao escolher; vazio no prop_cs_gunrack.
local function classText(model, slot)
    local cls = Rack.SlotClass(model, slot)
    local name = cls and Config.ClassNames[cls]
    return name and (' (%s)'):format(name) or ''
end
local LIFT = 0.06     -- metros que a arma escolhida sobe, no eixo de cima do armário

-- ===================================================================================================
-- Utilitários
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

--- Os lugares chegam do servidor com chaves inteiras; um JSON pelo caminho podia trazê-las em texto.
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

--- A entidade a que um lugar se prende: o armário, ou a porta n nos lugares on = n.
local function holderOf(r, fit)
    if fit.on then
        local door = r.doorEnts and r.doorEnts[fit.on]
        return door and DoesEntityExist(door) and door or nil
    end
    return r.entity
end

--- Põe `obj` na mesma sala do interior que `parent`. Dentro de um MLO o GTA desenha cada entidade só quando a sala
--- dela está à vista; um objeto feito por script fica na sala onde a origem caiu (ou na de fora), e as armas e as
--- portas desapareciam conforme o sítio para onde se olhava. Fora de um interior, tira-o de qualquer sala (um objeto
--- de arma do monte pode vir de outro armário).
local function sameRoom(obj, parent)
    if not (obj and DoesEntityExist(obj) and parent and DoesEntityExist(parent)) then return end
    local interior = GetInteriorFromEntity(parent)
    local room = GetRoomKeyFromEntity(parent)
    if interior ~= 0 and room ~= 0 then
        ForceRoomForEntity(obj, interior, room)
        if GetRoomKeyFromEntity(obj) ~= room then
            -- o número do interior que o ForceRoomForEntity aceita pode ser o das coordenadas (interior_rooms.lua)
            local c = GetEntityCoords(parent)
            local other = GetInteriorAtCoords(c.x, c.y, c.z)
            if other ~= 0 and other ~= interior then ForceRoomForEntity(obj, other, room) end
        end
    else
        ClearRoomForEntity(obj)
    end
end

--- Uma arma presa ao armário no encaixe do seu modelo (rotação em ordem 2, como foi medida). `lift` sobe-a.
local function attachToRack(obj, r, fit, lift)
    local holder = holderOf(r, fit)
    if not holder then return false end
    AttachEntityToEntity(obj, holder, 0, fit.offset.x, fit.offset.y, fit.offset.z + (lift or 0.0),
        fit.rot.x, fit.rot.y, fit.rot.z, false, false, false, false, 2, true)
    sameRoom(obj, r.entity)
    return true
end

--- Um objeto local com o modelo de uma arma, sem colisão, preso a um lugar do armário.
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
-- Armas com as peças: CreateWeaponObject
-- ===================================================================================================
--
-- Para mostrar acessórios e carregador, a arma do armário é um objeto de arma do GTA, que aceita peças. No GTA V
-- Enhanced, apagar estes objetos algumas vezes rebenta o jogo (citizenfx/rfc #495, o mesmo aviso da bancada do
-- gunny): por isso não se apagam, escondem-se e voltam a ser usados.

local WO = GunRacks.WeaponObject   -- shared/weapon_objects.lua: o monte de objetos de arma e o vestir

local function releaseGun(obj, weapon) WO.Release(obj, weapon) end

--- A arma de um lugar como foi guardada: os acessórios montados e o carregador que tinha (sem carregador, sem
--- nenhum). Só quando o modelo da arma no GTA é o modelo em que os lugares foram medidos; senão (a Assault Rifle,
--- medida no prop whip_gunprop_assaultrifle) o prop simples, sem peças. Devolve o objeto e se é do monte.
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
    WO.Dress(obj, entry)   -- carregador, acessórios e pintura, como foi guardada

    attachToRack(obj, r, fit)
    return obj, true
end

-- ===================================================================================================
-- As portas
-- ===================================================================================================

--- Prende cada porta ao corpo na dobradiça, aberta a fração r.doorK (0 fechada, 1 aberta).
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

--- Roda as portas até ao estado novo, em Doors.AnimMs. Uma volta nova interrompe a anterior.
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
-- As armas guardadas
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
        Whip.core:Notify('Arma tirada do armário', 'success')
    else
        Whip.core:Notify(why or 'Não foi possível tirar a arma', 'error')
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

--- O registo do armário desta entidade, criado ou refeito se ela mudou de sítio; nesse caso pede o conteúdo ao
--- servidor (espera pela resposta). nil se a entidade não é um armário.
-- Armários que outro recurso usa com regras próprias (ex.: o cacifo de uma polícia): o servidor
-- desse recurso põe as posições em GlobalState.norte_gunracks_ignore = { { x, y, z }, ... }. Um prop a menos de 1,5 m
-- de uma delas não é tratado aqui (sem armas desenhadas, sem opções, sem ponto).
local ignoredEnts = {}   -- [entidade] = true: props de outros recursos (export IgnoreEntity)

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

local function track(ent)
    local model = modelOf(ent)
    if not model or ignored(ent) then return nil end
    local c = GetEntityCoords(ent)
    local key = Rack.RackKey(model, c.x, c.y, c.z)
    local r = racks[ent]
    if r and r.key == key then return r end
    if r then forget(ent) end
    local other = byKey[key]
    if other and other ~= ent then forget(other) end   -- o mesmo armário com outra entidade (prop recriado)

    local t = Rack.Type(model)
    r = { entity = ent, model = model, hasDoors = t.doors ~= nil, code = t.code, key = key, coords = c, items = {},
          objects = {}, pooled = {}, doorEnts = {} }
    racks[ent] = r
    byKey[key] = ent

    local answer = Whip.core:Callback('norte_gunracks:get', model, c.x, c.y, c.z)
    if racks[ent] ~= r then return racks[ent] end   -- refeito ou perdido entretanto
    if type(answer) == 'table' then
        r.items = normalise(answer.items)
        r.open = answer.open == true
        r.hasCode = answer.hasCode == true
    end
    if r.hasDoors then spawnDoors(r) end
    drawRack(r)
    return r
end

--- Uma vez por segundo, enquanto houver armários seguidos: esquece os que desapareceram ou ficaram longe, e volta a
--- seguir um que mudou de sítio depois de ele parar (a mesma posição em duas voltas), para um prop a ser colocado
--- não pedir o conteúdo a cada passo.
local refreshPrompts   -- declarado mais abaixo, com as ações
local refreshAt = nil

--- Pede uma limpeza dos pontos daqui a pouco (várias mudanças seguidas dão uma só).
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

--- O armário de uma interação: o que está seguido, ou seguido agora (espera pelo servidor).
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

-- Um prop de armário apareceu ou desapareceu (o /gunrack, client/placement.lua).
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
    swingDoors(r)   -- uma escolha a meio neste armário acaba sozinha (stillUsable) quando ele fecha
end)

-- ===================================================================================================
-- Guardar: escolher o lugar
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

--- O lugar escolhido, ou nil se o jogador cancelou ou saiu dali.
local function chooseSlot(r, weapon)
    local slots = freeSlots(r, weapon)
    if #slots == 0 then return nil, 'Não há lugar livre para esta arma' end

    local info = Rack.WeaponInfo(weapon)
    local hash = info and info.prop and joaat(info.prop)
    if not hash or not loadModel(hash) then return nil, 'Não foi possível mostrar a arma' end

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

        -- O E que abriu isto não conta: só um E novo, depois de 250 ms.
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
        if ctx.refuse then ctx.refuse('O armário ainda está a carregar') end
        return
    end

    local drawn = exports.whip_gunny:GetDrawnWeapon()
    if not drawn then
        if ctx.refuse then ctx.refuse('Tens de ter uma arma na mão') end
        return
    end
    if not Rack.Fits(r.model, drawn.item) then
        if ctx.refuse then ctx.refuse('Esta arma não cabe neste armário') end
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

    -- A arma vai para o coldre primeiro: o gunny guarda as balas dela antes de ela sair dos bolsos.
    local free, blocked = Whip.core:FreeHands()
    if not free then
        Whip.core:Notify(blocked or 'Não consegues guardar a arma agora', 'error')
        return
    end

    local done, err = Whip.core:Callback('norte_gunracks:store', r.model, r.coords.x, r.coords.y, r.coords.z,
        slot, { sub = drawn.pocket or 'player', slot = drawn.slot })
    if done == true then
        Whip.core:Notify(('%s guardada no lugar %d'):format(drawn.label or 'Arma', slot), 'success')
    else
        Whip.core:Notify(err or 'Não foi possível guardar a arma', 'error')
    end
end

-- ===================================================================================================
-- Tirar: escolher a arma
-- ===================================================================================================

local function occupiedSlots(r)
    local out = {}
    for slot in pairs(r.items) do out[#out + 1] = slot end
    table.sort(out)
    return out
end

--- O lugar da arma escolhida, ou nil se o jogador cancelou ou saiu dali. A escolhida sobe LIFT metros; as outras
--- ficam no sítio. Se o armário mudar entretanto (outro jogador), a lista e a arma levantada acompanham.
local function chooseTake(r)
    local slots = occupiedSlots(r)
    if #slots == 0 then return nil, 'O armário está vazio' end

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
        Whip.core:ShowText(TAKE_HINT:format(info and info.label or 'Arma', slot, classText(r.model, slot)),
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

        -- O armário mudou (o servidor mandou outro conteúdo e as armas foram desenhadas de novo).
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
        if ctx.refuse then ctx.refuse('O armário ainda está a carregar') end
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
-- Portas e código
-- ===================================================================================================
--
-- O código escreve-se no teclado da porta (client/keypad.lua), numa thread à parte: o onSelect volta logo e o prompt
-- fecha. Sem a porta desenhada (o modelo não carregou), pede-se numa janela do whip_core (Input).

local function doorCall(r, action, code)
    return Whip.core:Callback('norte_gunracks:door', action, r.model, r.coords.x, r.coords.y, r.coords.z, code or '')
end

--- Pede o código numa janela. Devolve o texto, ou nil se o jogador fechou a janela.
local function askCode(title)
    local values = Whip.core:Input(title, {
        { type = 'password', label = ('Código (%d a %d algarismos)'):format(Code.Min, Code.Max), required = true },
    })
    local code = type(values) == 'table' and tostring(values[1] or '') or nil
    if not code or code == '' then return nil end
    if not code:match('^%d+$') or #code < Code.Min or #code > Code.Max then
        Whip.core:Notify(('O código tem de ter %d a %d algarismos'):format(Code.Min, Code.Max), 'error')
        return nil
    end
    return code
end

--- A porta com o teclado deste cofre e o teclado (Config.Keypads), ou nil se ela não está desenhada.
local function keypadDoor(r)
    local kp = Config.Keypads and Config.Keypads[r.model]
    local door = kp and r.doorEnts and r.doorEnts[kp.door]
    if door and DoesEntityExist(door) then return door, kp end
    return nil
end

local function setCode(r, title)
    local door, kp = keypadDoor(r)
    if door then
        local saved = GunRacks.Keypad.Run(door, kp, 'NOVO CODIGO', function(code)
            return doorCall(r, 'setcode', code)
        end)
        if saved then Whip.core:Notify('Código do cofre guardado', 'success') end
        return
    end
    local code = askCode(title)
    if not code then return end
    local ok, why = doorCall(r, 'setcode', code)
    if ok == true then
        Whip.core:Notify('Código do cofre guardado', 'success')
    else
        Whip.core:Notify(why or 'Não foi possível guardar o código', 'error')
    end
end

local busyDoor = false

--- Corre fn(r) numa thread à parte, uma de cada vez, com o armário da interação.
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
            if ok ~= true then Whip.core:Notify(why or 'Não foi possível abrir', 'error') end
            return
        end
        if not r.hasCode then
            setCode(r, 'Escolhe o código do cofre')
            return
        end
        local door, kp = keypadDoor(r)
        if door then
            local opened = GunRacks.Keypad.Run(door, kp, 'CODIGO', function(code)
                local ok, why = doorCall(r, 'open', code)
                if ok == true then return true end
                if why == 'nocode' then r.hasCode = false end
                PlaySoundFrontend(-1, 'Hack_Failed', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
                return false, why
            end)
            if opened then PlaySoundFrontend(-1, 'Hack_Success', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true) end
            return
        end
        local code = askCode('Código do cofre')
        if not code then return end
        local ok, why = doorCall(r, 'open', code)
        if ok == true then
            PlaySoundFrontend(-1, 'Hack_Success', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
        elseif why == 'nocode' then
            r.hasCode = false
            Whip.core:Notify('Este cofre ainda não tem código: escolhe um', 'info')
        else
            PlaySoundFrontend(-1, 'Hack_Failed', 'DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS', true)
            Whip.core:Notify(why or 'Código errado', 'error')
        end
    end)
end

local function closeDoors(ctx)
    doorTask(ctx, function(r)
        local ok, why = doorCall(r, 'close')
        if ok ~= true then Whip.core:Notify(why or 'Não foi possível fechar', 'error') end
    end)
end

-- ===================================================================================================
-- Declarações
-- ===================================================================================================

local function rackOf(ctx)
    return ctx and ctx.entity and racks[ctx.entity] or nil
end

local function usable(ctx)
    -- armario de outro recurso (GlobalState.norte_gunracks_ignore): as opcoes sao as dele, nao estas
    if ctx and ctx.entity and ignored(ctx.entity) then return false end
    -- um prop que ja foi apagado (o ponto do whip_core ainda la estava): nada a fazer nele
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
            label = 'Guardar arma',
            icon = 'place',
            canInteract = function(ctx)
                return not picking and usable(ctx) and exports.whip_gunny:IsWeaponDrawn() == true
            end,
            onSelect = storeWeapon,
        },
        {
            id = 'take',
            label = 'Tirar arma',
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
            label = t.code and 'Abrir cofre' or 'Abrir portas',
            icon = 'unlock',
            canInteract = function(ctx)
                local r = rackOf(ctx)
                return not picking and not busyDoor and r ~= nil and not r.open
            end,
            onSelect = openDoors,
        })
        options[#options + 1] = {
            id = 'close',
            label = t.code and 'Fechar cofre' or 'Fechar portas',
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
                label = 'Mudar código',
                icon = 'settings',
                canInteract = function(ctx)
                    local r = rackOf(ctx)
                    return not picking and not busyDoor and r ~= nil and r.open == true
                end,
                onSelect = function(ctx)
                    doorTask(ctx, function(r) setCode(r, 'Novo código do cofre') end)
                end,
            }
        end
    end
    -- O ponto à frente do armário (PromptOffsets em config.lua); sem linha, o sítio do whip_core.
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
        -- os armários de outros recursos (ignored) não mostram o ponto
        canInteract = function(ctx)
            local e = ctx and ctx.entity
            return not (e and (ignored(e) or not DoesEntityExist(e)))
        end,
        onFound = rackFound,
        onLost = rackLost,
        options = options,
    }
end

--- Declara de novo as ações: o whip_core larga os pontos que tinha (os repetidos também) e volta a pôr um em cada
--- armário que está mesmo lá.
refreshPrompts = function()
    for _, model in ipairs(Rack.Models) do
        Whip.core:RemoveAction('rack_' .. model)
        Whip.core:AddAction(actionFor(model))
    end
end

Whip.register(function()
    -- whip_core (re)começou: o que estava desenhado volta a ser pedido pelo onFound de cada prop.
    for ent in pairs(racks) do forget(ent) end
    racks, byKey = {}, {}

    -- Um só ponto em cada modelo de armário com as opções, cada uma só quando faz sentido: duas ações no mesmo
    -- modelo dão dois pontos sobrepostos, e o whip_core mostrava só um deles.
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
-- Para outros recursos (ex.: o cacifo de armas de uma polícia): as medidas dos armários, só leitura
-- ===================================================================================================

--- O encaixe de uma arma num lugar de um armário: { offset, rot, on? } (on = a porta n), ou nil.
exports('GetRackFit', function(model, weapon, slot)
    local f = Rack.SlotFor(model, weapon, tonumber(slot))
    if not f then return nil end
    return { offset = f.offset, rot = f.rot, on = f.on }
end)

--- Pode esta arma ir para este lugar, com estes lugares ocupados ({ [slot] = item })? true ou false, porquê.
exports('CanUseRackSlot', function(model, weapon, slot, occupied)
    return Rack.CanUseSlot(model, weapon, math.tointeger(tonumber(slot)) or 0, occupied or {})
end)

--- Quantos lugares tem o modelo, e o modelo (prop) da arma.
exports('GetRackSlotCount', function(model) return Rack.SlotCount(model) end)
exports('GetRackWeaponProp', function(weapon)
    local info = Rack.WeaponInfo(weapon)
    return info and info.prop or nil
end)

--- Põe um objeto na mesma sala do interior que outro (num MLO os objetos de script desapareciam conforme o ângulo).
exports('SameRoom', function(obj, parent) sameRoom(obj, parent) end)

--- Um prop de outro recurso (ex.: o cacifo de uma polícia): este recurso não lhe põe as opções dele.
exports('IgnoreEntity', function(ent, on)
    if type(ent) ~= 'number' or ent == 0 then return end
    ignoredEnts[ent] = on ~= false or nil
    if on ~= false and racks[ent] then forget(ent) end
end)
