-- norte_gunracks — configuração (os dois lados)

Config = {}

-- Metros a que o jogador tem de estar do armário para guardar ou tirar (o servidor confirma). Os racks maiores
-- medem 1,5 m: a distância conta a partir da origem do prop, no centro do fundo.
Config.Reach = 2.5

-- Metros a que as armas guardadas aparecem desenhadas no armário.
Config.DrawDistance = 50.0

-- O prefixo da chave do contentor do whip_core de cada armário ('<prefixo><chave do armário>'). Mudá-lo num
-- servidor que já tem armas guardadas deixa essas armas nos contentores antigos.
Config.ContainerPrefix = 'norte_gunracks:'

-- O nome dos contentores no gestor de contentores do /whip, quando o modelo não tem nome próprio.
Config.ContainerName = 'Armário de armas'

-- O armário do GTA (prop_cs_gunrack) também guarda armas, com os lugares de data/prop_cs_gunrack.lua.
-- false: só os 7 props deste recurso.
Config.UseGtaRack = true

-- O nome de cada tipo de lugar (o texto ao escolher o lugar).
Config.ClassNames = {
    longa = 'Armas longas',
    smg = 'SMG',
    pistola = 'Pistolas',
}

-- As portas (armários e cofres): cada porta é um prop à parte, preso ao corpo na dobradiça e rodado em Z.
Config.Doors = {
    AnimMs = 900,              -- quanto demora a abrir ou fechar
    AutoCloseSeconds = 120,    -- nos cofres: fecham este tempo depois da última mudança
}

-- O código dos cofres (nr_gunsafe e nr_gunsafe_xl). O primeiro a abrir um cofre escolhe o código.
Config.Code = {
    Min = 4,                   -- algarismos
    Max = 8,
    MaxTries = 5,              -- códigos errados seguidos antes de bloquear esse jogador
    LockoutSeconds = 60,
}

-- Colocar armários no mundo com /gunrack (staff). Ficam guardados no servidor e aparecem a todos.
-- Os armários também funcionam se vierem de um mapa (.ymap) ou de outro recurso: basta o prop estar no mundo.
Config.Placement = {
    Enabled = true,
    Ace = 'norte_gunracks.place',  -- add_ace group.admin norte_gunracks.place allow
    SpawnDistance = 80.0,          -- metros a que o prop aparece a cada jogador
    MaxPlaced = 300,
    Reach = 8.0,                   -- metros à frente da câmara onde se pousa
    TurnStep = 15.0,               -- graus por clique da roda do rato (Shift: TurnFine)
    TurnFine = 1.0,
    LiftStep = 0.01,               -- metros por PageUp / PageDown
    RemoveRadius = 3.0,            -- /gunrack remover tira o armário colocado mais perto, até esta distância
}

-- O teclado de cada cofre, no referencial da porta `door` (o número em doors de data/props.lua): o retângulo da
-- textura nr_gr_keypad (min/max em x e z, o plano em y), de onde a câmara olha para ele, e o tamanho dos algarismos
-- no ecrã verde. Medido nos modelos: só muda se o modelo mudar.
Config.Keypads = {
    nr_gunsafe = {
        door = 1,
        min = vector2(-0.52, 1.10), max = vector2(-0.36, 1.26), y = -0.0965,
        camera = vector3(-0.44, -0.42, 1.19), fov = 40.0, TextScale = 0.7,
    },
    nr_gunsafe_xl = {
        door = 2,
        min = vector2(-0.52, 1.10), max = vector2(-0.36, 1.26), y = -0.0965,
        camera = vector3(-0.44, -0.42, 1.19), fov = 40.0, TextScale = 0.7,
    },
}

-- Onde fica o ponto de interação de cada armário, no referencial do prop (x de lado, y para a frente, z para cima) e
-- a direção para onde o ponto olha (w, graus). Os props têm a frente em -Y, por isso o ponto fica em y negativo e
-- olha a 180. Sem linha (o prop_cs_gunrack), o whip_core põe-no 0,4 m à frente, virado para o jogador.
Config.PromptOffsets = {
    nr_gunrack_wall_a = vector4(-0.033, -0.010, 0.483, 180.0),
    nr_gunrack_wall_b = vector4(-0.010, -0.210, 0.076, 180.0),
    nr_gunrack_floor = vector4(-0.391, -0.256, 0.615, 180.0),
    nr_gunlocker_mesh = vector4(0.006, -0.380, 0.942, 180.0),
    nr_gunlocker_steel = vector4(0.007, -0.250, 0.698, 180.0),
    nr_gunsafe = vector4(-0.148, -0.340, 0.731, 180.0),
    nr_gunsafe_xl = vector4(0.10, -0.46, 0.85, 180.0),
}

-- Metros que duas armas vizinhas se podem sobrepor ao longo da fila (span em data/props.lua). As pontas das armas
-- (carregador, mira) ficam a profundidades diferentes, por isso um pouco de sobreposição não se vê.
Config.SpanTolerance = 0.025
