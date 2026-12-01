-- norte_gunracks — os props e os lugares de cada arma (os dois lados)
--
-- GERADO por um gerador em Blender (fit.py) a partir da geometria dos modelos do whip_gunny.
-- Não editar à mão: mudar design.py e correr fit.py outra vez. Rotação em ordem 2 (Rz*Rx*Ry), graus.
-- group: lugares da mesma fila. span: o espaço da arma ao longo da fila (z nos ganchos, x nos outros); duas armas
-- do mesmo grupo só não ficam juntas se os spans se sobrepõem.
-- on = n: o lugar é na porta n de doors (referencial da porta). class: o tipo de arma de cada lugar.

GunRacks.Props = {
    ['nr_gunrack_wall_a'] = {
        label = 'Rack de parede (ganchos)',
        slotCount = 10,
        group = { 1, 1, 1, 1, 1, 2, 2, 2, 2, 2 },
        kind = { 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'H' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa' },
        weapons = {
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.56550, -0.08150, 1.49495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.3731, 1.5845) },
                [2] = { offset = vector3(-0.56550, -0.08150, 1.15495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.0331, 1.2445) },
                [3] = { offset = vector3(-0.56550, -0.08150, 0.81495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.6931, 0.9045) },
                [4] = { offset = vector3(-0.56550, -0.08150, 0.47495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.3531, 0.5645) },
                [5] = { offset = vector3(-0.56550, -0.08150, 0.13495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.0131, 0.2245) },
                [6] = { offset = vector3(0.43450, -0.08150, 1.49495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.3731, 1.5845) },
                [7] = { offset = vector3(0.43450, -0.08150, 1.15495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.0331, 1.2445) },
                [8] = { offset = vector3(0.43450, -0.08150, 0.81495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.6931, 0.9045) },
                [9] = { offset = vector3(0.43450, -0.08150, 0.47495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.3531, 0.5645) },
                [10] = { offset = vector3(0.43450, -0.08150, 0.13495), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.0131, 0.2245) },
            },
            -- Micro SMG | modelo: w_sb_microsmg
            ['gunny_microsmg'] = {
                [1] = { offset = vector3(-0.38244, -0.08150, 1.52368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(1.4128, 1.6054) },
                [2] = { offset = vector3(-0.38244, -0.08150, 1.18368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(1.0728, 1.2654) },
                [3] = { offset = vector3(-0.38244, -0.08150, 0.84368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.7328, 0.9254) },
                [4] = { offset = vector3(-0.38244, -0.08150, 0.50368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.3928, 0.5854) },
                [5] = { offset = vector3(-0.38244, -0.08150, 0.16368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.0528, 0.2454) },
                [6] = { offset = vector3(0.61756, -0.08150, 1.52368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(1.4128, 1.6054) },
                [7] = { offset = vector3(0.61756, -0.08150, 1.18368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(1.0728, 1.2654) },
                [8] = { offset = vector3(0.61756, -0.08150, 0.84368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.7328, 0.9254) },
                [9] = { offset = vector3(0.61756, -0.08150, 0.50368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.3928, 0.5854) },
                [10] = { offset = vector3(0.61756, -0.08150, 0.16368), rot = vector3(0.0000, -2.0000, -0.0000), span = vector2(0.0528, 0.2454) },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.36044, -0.08321, 1.55328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4410, 1.6436) },
                [2] = { offset = vector3(-0.36044, -0.08321, 1.21328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.1010, 1.3036) },
                [3] = { offset = vector3(-0.36044, -0.08321, 0.87328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.7610, 0.9636) },
                [4] = { offset = vector3(-0.36044, -0.08321, 0.53328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.4210, 0.6236) },
                [5] = { offset = vector3(-0.36044, -0.08321, 0.19328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.0810, 0.2836) },
                [6] = { offset = vector3(0.63956, -0.08321, 1.55328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4410, 1.6436) },
                [7] = { offset = vector3(0.63956, -0.08321, 1.21328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.1010, 1.3036) },
                [8] = { offset = vector3(0.63956, -0.08321, 0.87328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.7610, 0.9636) },
                [9] = { offset = vector3(0.63956, -0.08321, 0.53328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.4210, 0.6236) },
                [10] = { offset = vector3(0.63956, -0.08321, 0.19328), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.0810, 0.2836) },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.59401, -0.08134, 1.53592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4106, 1.6283) },
                [2] = { offset = vector3(-0.59401, -0.08134, 1.19592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.0706, 1.2883) },
                [3] = { offset = vector3(-0.59401, -0.08134, 0.85592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.7306, 0.9483) },
                [4] = { offset = vector3(-0.59401, -0.08134, 0.51592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.3906, 0.6083) },
                [5] = { offset = vector3(-0.59401, -0.08134, 0.17592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.0506, 0.2683) },
                [6] = { offset = vector3(0.40599, -0.08134, 1.53592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4106, 1.6283) },
                [7] = { offset = vector3(0.40599, -0.08134, 1.19592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.0706, 1.2883) },
                [8] = { offset = vector3(0.40599, -0.08134, 0.85592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.7306, 0.9483) },
                [9] = { offset = vector3(0.40599, -0.08134, 0.51592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.3906, 0.6083) },
                [10] = { offset = vector3(0.40599, -0.08134, 0.17592), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.0506, 0.2683) },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.49179, -0.08541, 1.51249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(1.3843, 1.6362) },
                [2] = { offset = vector3(-0.49179, -0.08541, 1.17249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(1.0443, 1.2962) },
                [3] = { offset = vector3(-0.49179, -0.08541, 0.83249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.7043, 0.9562) },
                [4] = { offset = vector3(-0.49179, -0.08541, 0.49249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.3643, 0.6162) },
                [5] = { offset = vector3(-0.49179, -0.08541, 0.15249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.0243, 0.2762) },
                [6] = { offset = vector3(0.50821, -0.08541, 1.51249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(1.3843, 1.6362) },
                [7] = { offset = vector3(0.50821, -0.08541, 1.17249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(1.0443, 1.2962) },
                [8] = { offset = vector3(0.50821, -0.08541, 0.83249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.7043, 0.9562) },
                [9] = { offset = vector3(0.50821, -0.08541, 0.49249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.3643, 0.6162) },
                [10] = { offset = vector3(0.50821, -0.08541, 0.15249), rot = vector3(88.5000, 90.0000, -90.0000), span = vector2(0.0243, 0.2762) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.68207, -0.08167, 1.56168), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.4810, 1.6660) },
                [2] = { offset = vector3(-0.68207, -0.08167, 1.22168), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.1410, 1.3260) },
                [3] = { offset = vector3(-0.68207, -0.08167, 0.88168), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.8010, 0.9860) },
                [4] = { offset = vector3(-0.68207, -0.08167, 0.54168), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.4610, 0.6460) },
                [5] = { offset = vector3(-0.68207, -0.08167, 0.20168), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.1210, 0.3060) },
                [6] = { offset = vector3(0.49305, -0.08189, 1.50440), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.4231, 1.6083) },
                [7] = { offset = vector3(0.49305, -0.08189, 1.16440), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.0831, 1.2683) },
                [8] = { offset = vector3(0.49305, -0.08189, 0.82440), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.7431, 0.9283) },
                [9] = { offset = vector3(0.49305, -0.08189, 0.48440), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.4031, 0.5883) },
                [10] = { offset = vector3(0.49305, -0.08189, 0.14440), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.0631, 0.2483) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.58616, -0.08150, 1.54420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(1.4113, 1.6426) },
                [2] = { offset = vector3(-0.58616, -0.08150, 1.20420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(1.0713, 1.3026) },
                [3] = { offset = vector3(-0.58616, -0.08150, 0.86420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.7313, 0.9626) },
                [4] = { offset = vector3(-0.58616, -0.08150, 0.52420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.3913, 0.6226) },
                [5] = { offset = vector3(-0.58616, -0.08150, 0.18420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.0513, 0.2826) },
                [6] = { offset = vector3(0.41384, -0.08150, 1.54420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(1.4113, 1.6426) },
                [7] = { offset = vector3(0.41384, -0.08150, 1.20420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(1.0713, 1.3026) },
                [8] = { offset = vector3(0.41384, -0.08150, 0.86420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.7313, 0.9626) },
                [9] = { offset = vector3(0.41384, -0.08150, 0.52420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.3913, 0.6226) },
                [10] = { offset = vector3(0.41384, -0.08150, 0.18420), rot = vector3(0.0000, -3.0000, -0.0000), span = vector2(0.0513, 0.2826) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.54574, -0.08150, 1.54592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.4166, 1.6023) },
                [2] = { offset = vector3(-0.54574, -0.08150, 1.20592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.0766, 1.2623) },
                [3] = { offset = vector3(-0.54574, -0.08150, 0.86592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.7366, 0.9223) },
                [4] = { offset = vector3(-0.54574, -0.08150, 0.52592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.3966, 0.5823) },
                [5] = { offset = vector3(-0.54574, -0.08150, 0.18592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.0566, 0.2423) },
                [6] = { offset = vector3(0.45426, -0.08150, 1.54592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.4166, 1.6023) },
                [7] = { offset = vector3(0.45426, -0.08150, 1.20592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.0766, 1.2623) },
                [8] = { offset = vector3(0.45426, -0.08150, 0.86592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.7366, 0.9223) },
                [9] = { offset = vector3(0.45426, -0.08150, 0.52592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.3966, 0.5823) },
                [10] = { offset = vector3(0.45426, -0.08150, 0.18592), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.0566, 0.2423) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.35068, -0.08576, 1.58502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4752, 1.6851) },
                [2] = { offset = vector3(-0.35068, -0.08576, 1.24502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.1352, 1.3451) },
                [3] = { offset = vector3(-0.35068, -0.08576, 0.90502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.7952, 1.0051) },
                [4] = { offset = vector3(-0.35068, -0.08576, 0.56502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.4552, 0.6651) },
                [5] = { offset = vector3(-0.35068, -0.08576, 0.22502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.1152, 0.3251) },
                [6] = { offset = vector3(0.64932, -0.08576, 1.58502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4752, 1.6851) },
                [7] = { offset = vector3(0.64932, -0.08576, 1.24502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.1352, 1.3451) },
                [8] = { offset = vector3(0.64932, -0.08576, 0.90502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.7952, 1.0051) },
                [9] = { offset = vector3(0.64932, -0.08576, 0.56502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.4552, 0.6651) },
                [10] = { offset = vector3(0.64932, -0.08576, 0.22502), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(0.1152, 0.3251) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.45522, -0.08150, 1.56931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.4348, 1.6782) },
                [2] = { offset = vector3(-0.45522, -0.08150, 1.22931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.0948, 1.3382) },
                [3] = { offset = vector3(-0.45522, -0.08150, 0.88931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.7548, 0.9982) },
                [4] = { offset = vector3(-0.45522, -0.08150, 0.54931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.4148, 0.6582) },
                [5] = { offset = vector3(-0.45522, -0.08150, 0.20931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.0748, 0.3182) },
                [6] = { offset = vector3(0.54478, -0.08150, 1.56931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.4348, 1.6782) },
                [7] = { offset = vector3(0.54478, -0.08150, 1.22931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.0948, 1.3382) },
                [8] = { offset = vector3(0.54478, -0.08150, 0.88931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.7548, 0.9982) },
                [9] = { offset = vector3(0.54478, -0.08150, 0.54931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.4148, 0.6582) },
                [10] = { offset = vector3(0.54478, -0.08150, 0.20931), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.0748, 0.3182) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.56549, -0.08161, 1.55922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4232, 1.6616) },
                [2] = { offset = vector3(-0.56549, -0.08161, 1.21922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.0832, 1.3216) },
                [3] = { offset = vector3(-0.56549, -0.08161, 0.87922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.7432, 0.9816) },
                [4] = { offset = vector3(-0.56549, -0.08161, 0.53922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.4032, 0.6416) },
                [5] = { offset = vector3(-0.56549, -0.08161, 0.19922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.0632, 0.3016) },
                [6] = { offset = vector3(0.43451, -0.08161, 1.55922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4232, 1.6616) },
                [7] = { offset = vector3(0.43451, -0.08161, 1.21922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.0832, 1.3216) },
                [8] = { offset = vector3(0.43451, -0.08161, 0.87922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.7432, 0.9816) },
                [9] = { offset = vector3(0.43451, -0.08161, 0.53922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.4032, 0.6416) },
                [10] = { offset = vector3(0.43451, -0.08161, 0.19922), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(0.0632, 0.3016) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.54632, -0.08150, 1.55143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.4443, 1.6697) },
                [2] = { offset = vector3(-0.54632, -0.08150, 1.21143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.1043, 1.3297) },
                [3] = { offset = vector3(-0.54632, -0.08150, 0.87143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.7643, 0.9897) },
                [4] = { offset = vector3(-0.54632, -0.08150, 0.53143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.4243, 0.6497) },
                [5] = { offset = vector3(-0.54632, -0.08150, 0.19143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.0843, 0.3097) },
                [6] = { offset = vector3(0.45368, -0.08150, 1.55143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.4443, 1.6697) },
                [7] = { offset = vector3(0.45368, -0.08150, 1.21143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.1043, 1.3297) },
                [8] = { offset = vector3(0.45368, -0.08150, 0.87143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.7643, 0.9897) },
                [9] = { offset = vector3(0.45368, -0.08150, 0.53143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.4243, 0.6497) },
                [10] = { offset = vector3(0.45368, -0.08150, 0.19143), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.0843, 0.3097) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.49474, -0.08150, 1.55395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4524, 1.6814) },
                [2] = { offset = vector3(-0.49474, -0.08150, 1.21395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.1124, 1.3414) },
                [3] = { offset = vector3(-0.49474, -0.08150, 0.87395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7724, 1.0014) },
                [4] = { offset = vector3(-0.49474, -0.08150, 0.53395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.4324, 0.6614) },
                [5] = { offset = vector3(-0.49474, -0.08150, 0.19395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0924, 0.3214) },
                [6] = { offset = vector3(0.50526, -0.08150, 1.55395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4524, 1.6814) },
                [7] = { offset = vector3(0.50526, -0.08150, 1.21395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.1124, 1.3414) },
                [8] = { offset = vector3(0.50526, -0.08150, 0.87395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7724, 1.0014) },
                [9] = { offset = vector3(0.50526, -0.08150, 0.53395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.4324, 0.6614) },
                [10] = { offset = vector3(0.50526, -0.08150, 0.19395), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0924, 0.3214) },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.49163, -0.08966, 1.56348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.4528, 1.6472) },
                [2] = { offset = vector3(-0.49163, -0.08966, 1.22348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.1128, 1.3072) },
                [3] = { offset = vector3(-0.49163, -0.08966, 0.88348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.7728, 0.9672) },
                [4] = { offset = vector3(-0.49163, -0.08966, 0.54348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.4328, 0.6272) },
                [5] = { offset = vector3(-0.49163, -0.08966, 0.20348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.0928, 0.2872) },
                [6] = { offset = vector3(0.50837, -0.08966, 1.56348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.4528, 1.6472) },
                [7] = { offset = vector3(0.50837, -0.08966, 1.22348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.1128, 1.3072) },
                [8] = { offset = vector3(0.50837, -0.08966, 0.88348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.7728, 0.9672) },
                [9] = { offset = vector3(0.50837, -0.08966, 0.54348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.4328, 0.6272) },
                [10] = { offset = vector3(0.50837, -0.08966, 0.20348), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.0928, 0.2872) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.47988, -0.08150, 1.55133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.4103, 1.6221) },
                [2] = { offset = vector3(-0.47988, -0.08150, 1.21133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.0703, 1.2821) },
                [3] = { offset = vector3(-0.47988, -0.08150, 0.87133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.7303, 0.9421) },
                [4] = { offset = vector3(-0.47988, -0.08150, 0.53133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.3903, 0.6021) },
                [5] = { offset = vector3(-0.47988, -0.08150, 0.19133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.0503, 0.2621) },
                [6] = { offset = vector3(0.52012, -0.08150, 1.55133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.4103, 1.6221) },
                [7] = { offset = vector3(0.52012, -0.08150, 1.21133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.0703, 1.2821) },
                [8] = { offset = vector3(0.52012, -0.08150, 0.87133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.7303, 0.9421) },
                [9] = { offset = vector3(0.52012, -0.08150, 0.53133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.3903, 0.6021) },
                [10] = { offset = vector3(0.52012, -0.08150, 0.19133), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(0.0503, 0.2621) },
            },
            -- Service Carbine | modelo: w_ar_carbinerifle_reh
            ['gunny_tacticalrifle'] = {
                [1] = { offset = vector3(-0.67286, -0.08150, 1.60445), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.4866, 1.6972) },
                [2] = { offset = vector3(-0.67286, -0.08150, 1.26445), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.1466, 1.3572) },
                [3] = { offset = vector3(-0.67286, -0.08150, 0.92445), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(0.8066, 1.0172) },
                [4] = { offset = vector3(-0.67286, -0.08150, 0.58445), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(0.4666, 0.6772) },
                [5] = { offset = vector3(-0.67286, -0.08150, 0.24445), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(0.1266, 0.3372) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.57617, -0.08150, 1.50203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4095, 1.5895) },
                [2] = { offset = vector3(-0.57617, -0.08150, 1.16203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.0695, 1.2495) },
                [3] = { offset = vector3(-0.57617, -0.08150, 0.82203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7295, 0.9095) },
                [4] = { offset = vector3(-0.57617, -0.08150, 0.48203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.3895, 0.5695) },
                [5] = { offset = vector3(-0.57617, -0.08150, 0.14203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0495, 0.2295) },
                [6] = { offset = vector3(0.42383, -0.08150, 1.50203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4095, 1.5895) },
                [7] = { offset = vector3(0.42383, -0.08150, 1.16203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.0695, 1.2495) },
                [8] = { offset = vector3(0.42383, -0.08150, 0.82203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7295, 0.9095) },
                [9] = { offset = vector3(0.42383, -0.08150, 0.48203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.3895, 0.5695) },
                [10] = { offset = vector3(0.42383, -0.08150, 0.14203), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0495, 0.2295) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.71403, -0.07808, 1.58104), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(1.4853, 1.6852) },
                [2] = { offset = vector3(-0.71403, -0.07808, 1.24104), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(1.1453, 1.3452) },
                [3] = { offset = vector3(-0.71403, -0.07808, 0.90104), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.8053, 1.0052) },
                [4] = { offset = vector3(-0.71403, -0.07808, 0.56104), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.4653, 0.6652) },
                [5] = { offset = vector3(-0.71403, -0.07808, 0.22104), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.1253, 0.3252) },
                [6] = { offset = vector3(0.34597, -0.07662, 1.57506), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(1.4793, 1.6792) },
                [7] = { offset = vector3(0.34597, -0.07662, 1.23506), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(1.1393, 1.3392) },
                [8] = { offset = vector3(0.34597, -0.07662, 0.89506), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.7993, 0.9992) },
                [9] = { offset = vector3(0.34597, -0.07662, 0.55506), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.4593, 0.6592) },
                [10] = { offset = vector3(0.34597, -0.07662, 0.21506), rot = vector3(0.0000, 7.0000, -0.0000), span = vector2(0.1193, 0.3192) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.71787, -0.10187, 1.58225), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.4681, 1.6979) },
                [2] = { offset = vector3(-0.71787, -0.10187, 1.24225), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.1281, 1.3579) },
                [3] = { offset = vector3(-0.71787, -0.10187, 0.90225), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.7881, 1.0179) },
                [4] = { offset = vector3(-0.71787, -0.10187, 0.56225), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.4481, 0.6779) },
                [5] = { offset = vector3(-0.71787, -0.10187, 0.22225), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.1081, 0.3379) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.55048, -0.10187, 1.53780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(1.4202, 1.6704) },
                [2] = { offset = vector3(-0.55048, -0.10187, 1.19780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(1.0802, 1.3304) },
                [3] = { offset = vector3(-0.55048, -0.10187, 0.85780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.7402, 0.9904) },
                [4] = { offset = vector3(-0.55048, -0.10187, 0.51780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.4002, 0.6504) },
                [5] = { offset = vector3(-0.55048, -0.10187, 0.17780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.0602, 0.3104) },
                [6] = { offset = vector3(0.44952, -0.10187, 1.53780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(1.4202, 1.6704) },
                [7] = { offset = vector3(0.44952, -0.10187, 1.19780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(1.0802, 1.3304) },
                [8] = { offset = vector3(0.44952, -0.10187, 0.85780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.7402, 0.9904) },
                [9] = { offset = vector3(0.44952, -0.10187, 0.51780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.4002, 0.6504) },
                [10] = { offset = vector3(0.44952, -0.10187, 0.17780), rot = vector3(0.0000, -2.5000, -0.0000), span = vector2(0.0602, 0.3104) },
            },
            -- Gusenberg Sweeper | modelo: w_sb_gusenberg
            ['gunny_gusenberg'] = {
                [1] = { offset = vector3(-0.62893, -0.08126, 1.55895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(1.4498, 1.6313) },
                [2] = { offset = vector3(-0.62893, -0.08126, 1.21895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(1.1098, 1.2913) },
                [3] = { offset = vector3(-0.62893, -0.08126, 0.87895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.7698, 0.9513) },
                [4] = { offset = vector3(-0.62893, -0.08126, 0.53895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.4298, 0.6113) },
                [5] = { offset = vector3(-0.62893, -0.08126, 0.19895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.0898, 0.2713) },
                [6] = { offset = vector3(0.37107, -0.08126, 1.55895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(1.4498, 1.6313) },
                [7] = { offset = vector3(0.37107, -0.08126, 1.21895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(1.1098, 1.2913) },
                [8] = { offset = vector3(0.37107, -0.08126, 0.87895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.7698, 0.9513) },
                [9] = { offset = vector3(0.37107, -0.08126, 0.53895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.4298, 0.6113) },
                [10] = { offset = vector3(0.37107, -0.08126, 0.19895), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(0.0898, 0.2713) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.63484, -0.08141, 1.53214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.4294, 1.6289) },
                [2] = { offset = vector3(-0.63484, -0.08141, 1.19214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.0894, 1.2889) },
                [3] = { offset = vector3(-0.63484, -0.08141, 0.85214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.7494, 0.9489) },
                [4] = { offset = vector3(-0.63484, -0.08141, 0.51214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.4094, 0.6089) },
                [5] = { offset = vector3(-0.63484, -0.08141, 0.17214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.0694, 0.2689) },
                [6] = { offset = vector3(0.36516, -0.08141, 1.53214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.4294, 1.6289) },
                [7] = { offset = vector3(0.36516, -0.08141, 1.19214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.0894, 1.2889) },
                [8] = { offset = vector3(0.36516, -0.08141, 0.85214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.7494, 0.9489) },
                [9] = { offset = vector3(0.36516, -0.08141, 0.51214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.4094, 0.6089) },
                [10] = { offset = vector3(0.36516, -0.08141, 0.17214), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.0694, 0.2689) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.59582, -0.08126, 1.53042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4458, 1.6100) },
                [2] = { offset = vector3(-0.59582, -0.08126, 1.19042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.1058, 1.2700) },
                [3] = { offset = vector3(-0.59582, -0.08126, 0.85042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.7658, 0.9300) },
                [4] = { offset = vector3(-0.59582, -0.08126, 0.51042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.4258, 0.5900) },
                [5] = { offset = vector3(-0.59582, -0.08126, 0.17042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.0858, 0.2500) },
                [6] = { offset = vector3(0.40418, -0.08126, 1.53042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4458, 1.6100) },
                [7] = { offset = vector3(0.40418, -0.08126, 1.19042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.1058, 1.2700) },
                [8] = { offset = vector3(0.40418, -0.08126, 0.85042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.7658, 0.9300) },
                [9] = { offset = vector3(0.40418, -0.08126, 0.51042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.4258, 0.5900) },
                [10] = { offset = vector3(0.40418, -0.08126, 0.17042), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(0.0858, 0.2500) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.53221, -0.08158, 1.54629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.4618, 1.6327) },
                [2] = { offset = vector3(-0.53221, -0.08158, 1.20629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.1218, 1.2927) },
                [3] = { offset = vector3(-0.53221, -0.08158, 0.86629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.7818, 0.9527) },
                [4] = { offset = vector3(-0.53221, -0.08158, 0.52629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.4418, 0.6127) },
                [5] = { offset = vector3(-0.53221, -0.08158, 0.18629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.1018, 0.2727) },
                [6] = { offset = vector3(0.46779, -0.08158, 1.54629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.4618, 1.6327) },
                [7] = { offset = vector3(0.46779, -0.08158, 1.20629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.1218, 1.2927) },
                [8] = { offset = vector3(0.46779, -0.08158, 0.86629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.7818, 0.9527) },
                [9] = { offset = vector3(0.46779, -0.08158, 0.52629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.4418, 0.6127) },
                [10] = { offset = vector3(0.46779, -0.08158, 0.18629), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(0.1018, 0.2727) },
            },
            -- Assault Shotgun | modelo: w_sg_assaultshotgun
            ['gunny_assaultshotgun'] = {
                [1] = { offset = vector3(-0.71389, -0.08028, 1.61645), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.4805, 1.6911) },
                [2] = { offset = vector3(-0.71389, -0.08028, 1.27645), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.1405, 1.3511) },
                [3] = { offset = vector3(-0.71389, -0.08028, 0.93645), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(0.8005, 1.0111) },
                [4] = { offset = vector3(-0.71389, -0.08028, 0.59645), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(0.4605, 0.6711) },
                [5] = { offset = vector3(-0.71389, -0.08028, 0.25645), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(0.1205, 0.3311) },
                [6] = { offset = vector3(0.51746, -0.08150, 1.58219), rot = vector3(0.0000, 1.0000, -0.0000), span = vector2(1.4442, 1.6541) },
                [7] = { offset = vector3(0.51746, -0.08150, 1.24219), rot = vector3(0.0000, 1.0000, -0.0000), span = vector2(1.1042, 1.3141) },
                [8] = { offset = vector3(0.51746, -0.08150, 0.90219), rot = vector3(0.0000, 1.0000, -0.0000), span = vector2(0.7642, 0.9741) },
                [9] = { offset = vector3(0.51746, -0.08150, 0.56219), rot = vector3(0.0000, 1.0000, -0.0000), span = vector2(0.4242, 0.6341) },
                [10] = { offset = vector3(0.51746, -0.08150, 0.22219), rot = vector3(0.0000, 1.0000, -0.0000), span = vector2(0.0842, 0.2941) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.60933, -0.08126, 1.54746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4374, 1.6141) },
                [2] = { offset = vector3(-0.60933, -0.08126, 1.20746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.0974, 1.2741) },
                [3] = { offset = vector3(-0.60933, -0.08126, 0.86746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7574, 0.9341) },
                [4] = { offset = vector3(-0.60933, -0.08126, 0.52746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.4174, 0.5941) },
                [5] = { offset = vector3(-0.60933, -0.08126, 0.18746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0774, 0.2541) },
                [6] = { offset = vector3(0.39067, -0.08126, 1.54746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.4374, 1.6141) },
                [7] = { offset = vector3(0.39067, -0.08126, 1.20746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.0974, 1.2741) },
                [8] = { offset = vector3(0.39067, -0.08126, 0.86746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.7574, 0.9341) },
                [9] = { offset = vector3(0.39067, -0.08126, 0.52746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.4174, 0.5941) },
                [10] = { offset = vector3(0.39067, -0.08126, 0.18746), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(0.0774, 0.2541) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [1] = { offset = vector3(-0.65176, -0.08150, 1.57494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.5177, 1.6336) },
                [2] = { offset = vector3(-0.65176, -0.08150, 1.23494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.1777, 1.2936) },
                [3] = { offset = vector3(-0.65176, -0.08150, 0.89494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.8377, 0.9536) },
                [4] = { offset = vector3(-0.65176, -0.08150, 0.55494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.4977, 0.6136) },
                [5] = { offset = vector3(-0.65176, -0.08150, 0.21494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.1577, 0.2736) },
                [6] = { offset = vector3(0.34824, -0.08150, 1.57494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.5177, 1.6336) },
                [7] = { offset = vector3(0.34824, -0.08150, 1.23494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.1777, 1.2936) },
                [8] = { offset = vector3(0.34824, -0.08150, 0.89494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.8377, 0.9536) },
                [9] = { offset = vector3(0.34824, -0.08150, 0.55494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.4977, 0.6136) },
                [10] = { offset = vector3(0.34824, -0.08150, 0.21494), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(0.1577, 0.2736) },
            },
            -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
            ['gunny_bullpupshotgun'] = {
                [1] = { offset = vector3(-0.52744, -0.08150, 1.55374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.4164, 1.6448) },
                [2] = { offset = vector3(-0.52744, -0.08150, 1.21374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.0764, 1.3048) },
                [3] = { offset = vector3(-0.52744, -0.08150, 0.87374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.7364, 0.9648) },
                [4] = { offset = vector3(-0.52744, -0.08150, 0.53374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.3964, 0.6248) },
                [5] = { offset = vector3(-0.52744, -0.08150, 0.19374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.0564, 0.2848) },
                [6] = { offset = vector3(0.47256, -0.08150, 1.55374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.4164, 1.6448) },
                [7] = { offset = vector3(0.47256, -0.08150, 1.21374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.0764, 1.3048) },
                [8] = { offset = vector3(0.47256, -0.08150, 0.87374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.7364, 0.9648) },
                [9] = { offset = vector3(0.47256, -0.08150, 0.53374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.3964, 0.6248) },
                [10] = { offset = vector3(0.47256, -0.08150, 0.19374), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.0564, 0.2848) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.71964, -0.08150, 1.58574), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.4770, 1.6579) },
                [2] = { offset = vector3(-0.71964, -0.08150, 1.24574), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.1370, 1.3179) },
                [3] = { offset = vector3(-0.71964, -0.08150, 0.90574), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.7970, 0.9779) },
                [4] = { offset = vector3(-0.71964, -0.08150, 0.56574), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.4570, 0.6379) },
                [5] = { offset = vector3(-0.71964, -0.08150, 0.22574), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(0.1170, 0.2979) },
                [6] = { offset = vector3(0.43474, -0.08150, 1.57335), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.4637, 1.6491) },
                [7] = { offset = vector3(0.43474, -0.08150, 1.23335), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.1237, 1.3091) },
                [8] = { offset = vector3(0.43474, -0.08150, 0.89335), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.7837, 0.9691) },
                [9] = { offset = vector3(0.43474, -0.08150, 0.55335), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.4437, 0.6291) },
                [10] = { offset = vector3(0.43474, -0.08150, 0.21335), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(0.1037, 0.2891) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.72989, -0.08150, 1.62126), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.4789, 1.7020) },
                [2] = { offset = vector3(-0.72989, -0.08150, 1.28126), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(1.1389, 1.3620) },
                [3] = { offset = vector3(-0.72989, -0.08150, 0.94126), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.7989, 1.0220) },
                [4] = { offset = vector3(-0.72989, -0.08150, 0.60126), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.4589, 0.6820) },
                [5] = { offset = vector3(-0.72989, -0.08150, 0.26126), rot = vector3(0.0000, 5.5000, -0.0000), span = vector2(0.1189, 0.3420) },
                [6] = { offset = vector3(0.37502, -0.08150, 1.57182), rot = vector3(0.0000, 4.5000, -0.0000), span = vector2(1.4290, 1.6497) },
                [7] = { offset = vector3(0.37502, -0.08150, 1.23182), rot = vector3(0.0000, 4.5000, -0.0000), span = vector2(1.0890, 1.3097) },
                [8] = { offset = vector3(0.37502, -0.08150, 0.89182), rot = vector3(0.0000, 4.5000, -0.0000), span = vector2(0.7490, 0.9697) },
                [9] = { offset = vector3(0.37502, -0.08150, 0.55182), rot = vector3(0.0000, 4.5000, -0.0000), span = vector2(0.4090, 0.6297) },
                [10] = { offset = vector3(0.37502, -0.08150, 0.21182), rot = vector3(0.0000, 4.5000, -0.0000), span = vector2(0.0690, 0.2897) },
            },
        },
    },
    ['nr_gunrack_wall_b'] = {
        label = 'Rack de parede (painel)',
        slotCount = 6,
        group = { 1, 1, 1, 1, 1, 1 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'V' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa' },
        weapons = {
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.43584, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4686, -0.4148) },
                [2] = { offset = vector3(-0.25584, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2886, -0.2348) },
                [3] = { offset = vector3(-0.07584, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1086, -0.0548) },
                [4] = { offset = vector3(0.10416, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0714, 0.1252) },
                [5] = { offset = vector3(0.28416, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2514, 0.3052) },
                [6] = { offset = vector3(0.46416, -0.15154, 0.39045), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4314, 0.4852) },
            },
            -- Micro SMG | modelo: w_sb_microsmg
            ['gunny_microsmg'] = {
                [1] = { offset = vector3(-0.45024, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4742, -0.4263) },
                [2] = { offset = vector3(-0.27024, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2942, -0.2463) },
                [3] = { offset = vector3(-0.09024, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1142, -0.0663) },
                [4] = { offset = vector3(0.08976, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0658, 0.1137) },
                [5] = { offset = vector3(0.26976, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2458, 0.2937) },
                [6] = { offset = vector3(0.44976, -0.13786, 0.40266), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4258, 0.4737) },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.44829, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4751, -0.4249) },
                [2] = { offset = vector3(-0.26829, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2951, -0.2449) },
                [3] = { offset = vector3(-0.08829, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1151, -0.0649) },
                [4] = { offset = vector3(0.09171, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0649, 0.1151) },
                [5] = { offset = vector3(0.27171, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2449, 0.2951) },
                [6] = { offset = vector3(0.45171, -0.14030, 0.42805), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4249, 0.4751) },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.45016, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4744, -0.4267) },
                [2] = { offset = vector3(-0.27016, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2944, -0.2467) },
                [3] = { offset = vector3(-0.09016, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1144, -0.0667) },
                [4] = { offset = vector3(0.08984, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0656, 0.1133) },
                [5] = { offset = vector3(0.26984, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2456, 0.2933) },
                [6] = { offset = vector3(0.44984, -0.15218, 0.38232), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4256, 0.4733) },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.44609, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.4751, -0.4170) },
                [2] = { offset = vector3(-0.26609, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2951, -0.2370) },
                [3] = { offset = vector3(-0.08609, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.1151, -0.0570) },
                [4] = { offset = vector3(0.09391, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0649, 0.1230) },
                [5] = { offset = vector3(0.27391, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.2449, 0.3030) },
                [6] = { offset = vector3(0.45391, -0.15505, 0.51941), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.4249, 0.4830) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.44961, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4778, -0.4119) },
                [2] = { offset = vector3(-0.26961, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2978, -0.2319) },
                [3] = { offset = vector3(-0.08961, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1178, -0.0519) },
                [4] = { offset = vector3(0.09039, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0622, 0.1281) },
                [5] = { offset = vector3(0.27039, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2422, 0.3081) },
                [6] = { offset = vector3(0.45039, -0.11629, 0.41595), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4222, 0.4881) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.45000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4832, -0.4168) },
                [2] = { offset = vector3(-0.27000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3032, -0.2368) },
                [3] = { offset = vector3(-0.09000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1232, -0.0568) },
                [4] = { offset = vector3(0.09000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0568, 0.1232) },
                [5] = { offset = vector3(0.27000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2368, 0.3032) },
                [6] = { offset = vector3(0.45000, -0.15691, 0.41731), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4168, 0.4832) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.45000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4759, -0.4197) },
                [2] = { offset = vector3(-0.27000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2959, -0.2397) },
                [3] = { offset = vector3(-0.09000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1159, -0.0597) },
                [4] = { offset = vector3(0.09000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0641, 0.1203) },
                [5] = { offset = vector3(0.27000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2441, 0.3003) },
                [6] = { offset = vector3(0.45000, -0.15593, 0.36018), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4241, 0.4803) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.43462, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4864, -0.4083) },
                [2] = { offset = vector3(-0.25462, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3064, -0.2283) },
                [3] = { offset = vector3(-0.07462, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1264, -0.0483) },
                [4] = { offset = vector3(0.10538, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0536, 0.1317) },
                [5] = { offset = vector3(0.28538, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2336, 0.3117) },
                [6] = { offset = vector3(0.46538, -0.13786, 0.44221), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4136, 0.4917) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.45000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4832, -0.4168) },
                [2] = { offset = vector3(-0.27000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3032, -0.2368) },
                [3] = { offset = vector3(-0.09000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1232, -0.0568) },
                [4] = { offset = vector3(0.09000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0568, 0.1232) },
                [5] = { offset = vector3(0.27000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2368, 0.3032) },
                [6] = { offset = vector3(0.45000, -0.16618, 0.41975), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4168, 0.4832) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.44977, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4804, -0.4187) },
                [2] = { offset = vector3(-0.26977, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3004, -0.2387) },
                [3] = { offset = vector3(-0.08977, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1204, -0.0587) },
                [4] = { offset = vector3(0.09023, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0596, 0.1213) },
                [5] = { offset = vector3(0.27023, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2396, 0.3013) },
                [6] = { offset = vector3(0.45023, -0.16172, 0.41932), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4196, 0.4813) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.45000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4793, -0.4207) },
                [2] = { offset = vector3(-0.27000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2993, -0.2407) },
                [3] = { offset = vector3(-0.09000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1193, -0.0607) },
                [4] = { offset = vector3(0.09000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0607, 0.1193) },
                [5] = { offset = vector3(0.27000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2407, 0.2993) },
                [6] = { offset = vector3(0.45000, -0.13640, 0.44563), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4207, 0.4793) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.45917, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4912, -0.4271) },
                [2] = { offset = vector3(-0.27917, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3112, -0.2471) },
                [3] = { offset = vector3(-0.09917, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1312, -0.0671) },
                [4] = { offset = vector3(0.08083, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0488, 0.1129) },
                [5] = { offset = vector3(0.26083, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2288, 0.2929) },
                [6] = { offset = vector3(0.44083, -0.12986, 0.43701), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4088, 0.4729) },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.43633, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4920, -0.4070) },
                [2] = { offset = vector3(-0.25633, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3120, -0.2270) },
                [3] = { offset = vector3(-0.07633, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1320, -0.0470) },
                [4] = { offset = vector3(0.10367, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0480, 0.1330) },
                [5] = { offset = vector3(0.28367, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2280, 0.3130) },
                [6] = { offset = vector3(0.46367, -0.13835, 0.44172), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4080, 0.4930) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.44976, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4883, -0.4117) },
                [2] = { offset = vector3(-0.26976, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3083, -0.2317) },
                [3] = { offset = vector3(-0.08976, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1283, -0.0517) },
                [4] = { offset = vector3(0.09024, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0517, 0.1283) },
                [5] = { offset = vector3(0.27024, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2317, 0.3083) },
                [6] = { offset = vector3(0.45024, -0.16765, 0.40510), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4117, 0.4883) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.45000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4840, -0.4259) },
                [2] = { offset = vector3(-0.27000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3040, -0.2459) },
                [3] = { offset = vector3(-0.09000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1240, -0.0659) },
                [4] = { offset = vector3(0.09000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0560, 0.1141) },
                [5] = { offset = vector3(0.27000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2360, 0.2941) },
                [6] = { offset = vector3(0.45000, -0.12114, 0.39162), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4160, 0.4741) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.45488, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4944, -0.3880) },
                [2] = { offset = vector3(-0.27488, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3144, -0.2080) },
                [3] = { offset = vector3(-0.09488, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1344, -0.0280) },
                [4] = { offset = vector3(0.08512, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0456, 0.1520) },
                [5] = { offset = vector3(0.26512, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2256, 0.3320) },
                [6] = { offset = vector3(0.44512, -0.12761, 0.40315), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4056, 0.5120) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.44683, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5147, -0.3946) },
                [2] = { offset = vector3(-0.26683, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3347, -0.2146) },
                [3] = { offset = vector3(-0.08683, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1547, -0.0346) },
                [4] = { offset = vector3(0.09317, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0253, 0.1454) },
                [5] = { offset = vector3(0.27317, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2053, 0.3254) },
                [6] = { offset = vector3(0.45317, -0.14421, 0.39875), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3853, 0.5054) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.44170, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5096, -0.3968) },
                [2] = { offset = vector3(-0.26170, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3296, -0.2168) },
                [3] = { offset = vector3(-0.08170, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1496, -0.0368) },
                [4] = { offset = vector3(0.09830, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0304, 0.1432) },
                [5] = { offset = vector3(0.27830, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2104, 0.3232) },
                [6] = { offset = vector3(0.45830, -0.14519, 0.38069), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3904, 0.5032) },
            },
            -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
            ['gunny_sniperrifle'] = {
                [1] = { offset = vector3(-0.45073, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4844, -0.3960) },
                [2] = { offset = vector3(-0.27073, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3044, -0.2160) },
                [3] = { offset = vector3(-0.09073, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1244, -0.0360) },
                [4] = { offset = vector3(0.08927, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0556, 0.1440) },
                [5] = { offset = vector3(0.26927, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2356, 0.3240) },
                [6] = { offset = vector3(0.44927, -0.13249, 0.37190), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4156, 0.5040) },
            },
            -- Heavy Sniper | modelo: w_sr_heavysniper
            ['gunny_heavysniper'] = {
                [1] = { offset = vector3(-0.44951, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4769, -0.4119) },
                [2] = { offset = vector3(-0.26951, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2969, -0.2319) },
                [3] = { offset = vector3(-0.08951, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1169, -0.0519) },
                [4] = { offset = vector3(0.09049, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0631, 0.1281) },
                [5] = { offset = vector3(0.27049, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2431, 0.3081) },
                [6] = { offset = vector3(0.45049, -0.12810, 0.36213), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4231, 0.4881) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.45009, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4828, -0.3829) },
                [2] = { offset = vector3(-0.27009, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3028, -0.2029) },
                [3] = { offset = vector3(-0.09009, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1228, -0.0229) },
                [4] = { offset = vector3(0.08991, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0572, 0.1571) },
                [5] = { offset = vector3(0.26991, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2372, 0.3371) },
                [6] = { offset = vector3(0.44991, -0.13117, 0.35830), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4172, 0.5171) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.45000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4734, -0.4227) },
                [2] = { offset = vector3(-0.27000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2934, -0.2427) },
                [3] = { offset = vector3(-0.09000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1134, -0.0627) },
                [4] = { offset = vector3(0.09000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0666, 0.1173) },
                [5] = { offset = vector3(0.27000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2466, 0.2973) },
                [6] = { offset = vector3(0.45000, -0.11198, 0.40950), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4266, 0.4773) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.44999, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4726, -0.4089) },
                [2] = { offset = vector3(-0.26999, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2926, -0.2289) },
                [3] = { offset = vector3(-0.08999, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1126, -0.0489) },
                [4] = { offset = vector3(0.09001, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0674, 0.1311) },
                [5] = { offset = vector3(0.27001, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2474, 0.3111) },
                [6] = { offset = vector3(0.45001, -0.11985, 0.40324), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4274, 0.4911) },
            },
            -- Precision Rifle | modelo: w_sr_precisionrifle_reh
            ['gunny_precisionrifle'] = {
                [1] = { offset = vector3(-0.45073, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4771, -0.3892) },
                [2] = { offset = vector3(-0.27073, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2971, -0.2092) },
                [3] = { offset = vector3(-0.09073, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1171, -0.0292) },
                [4] = { offset = vector3(0.08927, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0629, 0.1508) },
                [5] = { offset = vector3(0.26927, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2429, 0.3308) },
                [6] = { offset = vector3(0.44927, -0.12956, 0.37288), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4229, 0.5108) },
            },
            -- Assault Shotgun | modelo: w_sg_assaultshotgun
            ['gunny_assaultshotgun'] = {
                [1] = { offset = vector3(-0.45098, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4803, -0.4109) },
                [2] = { offset = vector3(-0.27098, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3003, -0.2309) },
                [3] = { offset = vector3(-0.09098, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1203, -0.0509) },
                [4] = { offset = vector3(0.08902, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0597, 0.1291) },
                [5] = { offset = vector3(0.26902, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2397, 0.3091) },
                [6] = { offset = vector3(0.44902, -0.16618, 0.35041), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4197, 0.4891) },
            },
            -- Heavy Shotgun | modelo: w_sg_heavyshotgun
            ['gunny_heavyshotgun'] = {
                [1] = { offset = vector3(-0.45000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4729, -0.4163) },
                [2] = { offset = vector3(-0.27000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2929, -0.2363) },
                [3] = { offset = vector3(-0.09000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1129, -0.0563) },
                [4] = { offset = vector3(0.09000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0671, 0.1237) },
                [5] = { offset = vector3(0.27000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2471, 0.3037) },
                [6] = { offset = vector3(0.45000, -0.10759, 0.41389), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4271, 0.4837) },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.45000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4788, -0.4212) },
                [2] = { offset = vector3(-0.27000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2988, -0.2412) },
                [3] = { offset = vector3(-0.09000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1188, -0.0612) },
                [4] = { offset = vector3(0.09000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0612, 0.1188) },
                [5] = { offset = vector3(0.27000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2412, 0.2988) },
                [6] = { offset = vector3(0.45000, -0.14612, 0.41394), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4212, 0.4788) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.45000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4822, -0.4178) },
                [2] = { offset = vector3(-0.27000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3022, -0.2378) },
                [3] = { offset = vector3(-0.09000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1222, -0.0578) },
                [4] = { offset = vector3(0.09000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0578, 0.1222) },
                [5] = { offset = vector3(0.27000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2378, 0.3022) },
                [6] = { offset = vector3(0.45000, -0.13835, 0.39729), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4178, 0.4822) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [1] = { offset = vector3(-0.45000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4754, -0.4246) },
                [2] = { offset = vector3(-0.27000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2954, -0.2446) },
                [3] = { offset = vector3(-0.09000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1154, -0.0646) },
                [4] = { offset = vector3(0.09000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0646, 0.1154) },
                [5] = { offset = vector3(0.27000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2446, 0.2954) },
                [6] = { offset = vector3(0.45000, -0.09413, 0.23872), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4246, 0.4754) },
            },
            -- Musket | modelo: w_ar_musket
            ['gunny_musket'] = {
                [1] = { offset = vector3(-0.44999, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4705, -0.4161) },
                [2] = { offset = vector3(-0.26999, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2905, -0.2361) },
                [3] = { offset = vector3(-0.08999, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1105, -0.0561) },
                [4] = { offset = vector3(0.09001, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0695, 0.1239) },
                [5] = { offset = vector3(0.27001, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2495, 0.3039) },
                [6] = { offset = vector3(0.45001, -0.14525, 0.36532), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4295, 0.4839) },
            },
            -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
            ['gunny_bullpupshotgun'] = {
                [1] = { offset = vector3(-0.45244, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4769, -0.4256) },
                [2] = { offset = vector3(-0.27244, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2969, -0.2456) },
                [3] = { offset = vector3(-0.09244, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1169, -0.0656) },
                [4] = { offset = vector3(0.08756, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0631, 0.1144) },
                [5] = { offset = vector3(0.26756, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2431, 0.2944) },
                [6] = { offset = vector3(0.44756, -0.16521, 0.34602), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4231, 0.4744) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.45000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4813, -0.4192) },
                [2] = { offset = vector3(-0.27000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3013, -0.2392) },
                [3] = { offset = vector3(-0.09000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1213, -0.0592) },
                [4] = { offset = vector3(0.09000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0588, 0.1208) },
                [5] = { offset = vector3(0.27000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2387, 0.3008) },
                [6] = { offset = vector3(0.45000, -0.13884, 0.38996), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4187, 0.4808) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.45000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4725, -0.4266) },
                [2] = { offset = vector3(-0.27000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2925, -0.2466) },
                [3] = { offset = vector3(-0.09000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1125, -0.0666) },
                [4] = { offset = vector3(0.09000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0675, 0.1134) },
                [5] = { offset = vector3(0.27000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2475, 0.2934) },
                [6] = { offset = vector3(0.45000, -0.17204, 0.35334), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4275, 0.4734) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.45024, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5289, -0.3716) },
                [2] = { offset = vector3(-0.27024, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3489, -0.1916) },
                [3] = { offset = vector3(-0.09024, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1689, -0.0116) },
                [4] = { offset = vector3(0.08976, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0111, 0.1684) },
                [5] = { offset = vector3(0.26976, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1911, 0.3484) },
                [6] = { offset = vector3(0.44976, -0.12029, 0.35920), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3711, 0.5284) },
            },
        },
    },
    ['nr_gunrack_floor'] = {
        label = 'Rack de armas',
        slotCount = 14,
        group = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'PV', 'PV', 'PV', 'PV' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'pistola', 'pistola', 'pistola', 'pistola' },
        blockedSlots = {
            ['gunny_combatmg'] = { 1 },
            ['gunny_grenadelauncher'] = { 1, 10 },
            ['gunny_heavysniper_mk2'] = { 10 },
        },
        weapons = {
            -- Pistol | modelo: w_pi_pistol
            ['gunny_pistol'] = {
                [11] = { offset = vector3(-0.68976, -0.01001, 0.91682), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7034, -0.6766) },
                [12] = { offset = vector3(-0.61976, -0.01001, 0.91682), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6334, -0.6066) },
                [13] = { offset = vector3(-0.54976, -0.01001, 0.91682), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5634, -0.5366) },
                [14] = { offset = vector3(-0.47976, -0.01001, 0.91682), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4934, -0.4666) },
            },
            -- Pistol Mk II | modelo: w_pi_pistolmk2
            ['gunny_pistol_mk2'] = {
                [11] = { offset = vector3(-0.69141, -0.01146, 0.91701), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7058, -0.6742) },
                [12] = { offset = vector3(-0.62141, -0.01146, 0.91701), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6358, -0.6042) },
                [13] = { offset = vector3(-0.55141, -0.01146, 0.91701), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5658, -0.5342) },
                [14] = { offset = vector3(-0.48141, -0.01146, 0.91701), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4958, -0.4642) },
            },
            -- Combat Pistol | modelo: w_pi_combatpistol
            ['gunny_combatpistol'] = {
                [11] = { offset = vector3(-0.68976, -0.01611, 0.89094), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7054, -0.6746) },
                [12] = { offset = vector3(-0.61976, -0.01611, 0.89094), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6354, -0.6046) },
                [13] = { offset = vector3(-0.54976, -0.01611, 0.89094), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5654, -0.5346) },
                [14] = { offset = vector3(-0.47976, -0.01611, 0.89094), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4954, -0.4646) },
            },
            -- AP Pistol | modelo: w_pi_appistol
            ['gunny_appistol'] = {
                [11] = { offset = vector3(-0.68976, -0.00757, 0.93732), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7064, -0.6736) },
                [12] = { offset = vector3(-0.61976, -0.00757, 0.93732), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6364, -0.6036) },
                [13] = { offset = vector3(-0.54976, -0.00757, 0.93732), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5664, -0.5336) },
                [14] = { offset = vector3(-0.47976, -0.00757, 0.93732), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4964, -0.4636) },
            },
            -- Pistol .50 | modelo: w_pi_pistol50
            ['gunny_pistol50'] = {
                [11] = { offset = vector3(-0.69000, -0.02979, 0.97541), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7086, -0.6714) },
                [12] = { offset = vector3(-0.62000, -0.02979, 0.97541), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6386, -0.6014) },
                [13] = { offset = vector3(-0.55000, -0.02979, 0.97541), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5686, -0.5314) },
                [14] = { offset = vector3(-0.48000, -0.02979, 0.97541), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4986, -0.4614) },
            },
            -- SNS Pistol | modelo: w_pi_sns_pistol
            ['gunny_snspistol'] = {
                [11] = { offset = vector3(-0.68976, -0.01367, 0.84504), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7010, -0.6790) },
                [12] = { offset = vector3(-0.61976, -0.01367, 0.84504), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6310, -0.6090) },
                [13] = { offset = vector3(-0.54976, -0.01367, 0.84504), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5610, -0.5390) },
                [14] = { offset = vector3(-0.47976, -0.01367, 0.84504), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4910, -0.4690) },
            },
            -- SNS Pistol Mk II | modelo: w_pi_sns_pistolmk2
            ['gunny_snspistol_mk2'] = {
                [11] = { offset = vector3(-0.69171, -0.01318, 0.84553), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7049, -0.6751) },
                [12] = { offset = vector3(-0.62171, -0.01318, 0.84553), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6349, -0.6051) },
                [13] = { offset = vector3(-0.55171, -0.01318, 0.84553), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5649, -0.5351) },
                [14] = { offset = vector3(-0.48171, -0.01318, 0.84553), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4949, -0.4651) },
            },
            -- Heavy Pistol | modelo: w_pi_whip_heavypistol
            ['gunny_heavypistol'] = {
                [11] = { offset = vector3(-0.69273, -0.01769, 0.91438), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7054, -0.6746) },
                [12] = { offset = vector3(-0.62273, -0.01769, 0.91438), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6354, -0.6046) },
                [13] = { offset = vector3(-0.55273, -0.01769, 0.91438), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5654, -0.5346) },
                [14] = { offset = vector3(-0.48273, -0.01769, 0.91438), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4954, -0.4646) },
            },
            -- Vintage Pistol | modelo: w_pi_vintage_pistol
            ['gunny_vintagepistol'] = {
                [11] = { offset = vector3(-0.68927, -0.01367, 0.93977), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7010, -0.6790) },
                [12] = { offset = vector3(-0.61927, -0.01367, 0.93977), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6310, -0.6090) },
                [13] = { offset = vector3(-0.54927, -0.01367, 0.93977), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5610, -0.5390) },
                [14] = { offset = vector3(-0.47927, -0.01367, 0.93977), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4910, -0.4690) },
            },
            -- Ceramic Pistol | modelo: w_pi_ceramic_pistol
            ['gunny_ceramicpistol'] = {
                [11] = { offset = vector3(-0.68981, -0.01299, 0.87546), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7031, -0.6769) },
                [12] = { offset = vector3(-0.61981, -0.01299, 0.87546), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6331, -0.6069) },
                [13] = { offset = vector3(-0.54981, -0.01299, 0.87546), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5631, -0.5369) },
                [14] = { offset = vector3(-0.47981, -0.01299, 0.87546), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4931, -0.4669) },
            },
            -- Perico Pistol | modelo: w_pi_singleshoth4
            ['gunny_gadgetpistol'] = {
                [11] = { offset = vector3(-0.69024, -0.01392, 0.98615), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7020, -0.6780) },
                [12] = { offset = vector3(-0.62024, -0.01392, 0.98615), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6320, -0.6080) },
                [13] = { offset = vector3(-0.55024, -0.01392, 0.98615), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5620, -0.5380) },
                [14] = { offset = vector3(-0.48024, -0.01392, 0.98615), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4920, -0.4680) },
            },
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.33000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3627, -0.3090) },
                [2] = { offset = vector3(-0.22000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2527, -0.1990) },
                [3] = { offset = vector3(-0.11000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1427, -0.0890) },
                [4] = { offset = vector3(0.00000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0327, 0.0210) },
                [5] = { offset = vector3(0.11000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0773, 0.1310) },
                [6] = { offset = vector3(0.22000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1873, 0.2410) },
                [7] = { offset = vector3(0.33000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2973, 0.3510) },
                [8] = { offset = vector3(0.44000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4073, 0.4610) },
                [9] = { offset = vector3(0.55000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5173, 0.5710) },
                [10] = { offset = vector3(0.66000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6273, 0.6810) },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.32829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3551, -0.3049) },
                [2] = { offset = vector3(-0.21829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2451, -0.1949) },
                [3] = { offset = vector3(-0.10829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1351, -0.0849) },
                [4] = { offset = vector3(0.00171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0251, 0.0251) },
                [5] = { offset = vector3(0.11171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0849, 0.1351) },
                [6] = { offset = vector3(0.22171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1949, 0.2451) },
                [7] = { offset = vector3(0.33171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3049, 0.3551) },
                [8] = { offset = vector3(0.44171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4149, 0.4651) },
                [9] = { offset = vector3(0.55171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5249, 0.5751) },
                [10] = { offset = vector3(0.66171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6349, 0.6851) },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.33016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3544, -0.3067) },
                [2] = { offset = vector3(-0.22016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2444, -0.1967) },
                [3] = { offset = vector3(-0.11016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1344, -0.0867) },
                [4] = { offset = vector3(-0.00016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0244, 0.0233) },
                [5] = { offset = vector3(0.10984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0856, 0.1333) },
                [6] = { offset = vector3(0.21984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1956, 0.2433) },
                [7] = { offset = vector3(0.32984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3056, 0.3533) },
                [8] = { offset = vector3(0.43984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4156, 0.4633) },
                [9] = { offset = vector3(0.54984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5256, 0.5733) },
                [10] = { offset = vector3(0.65984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6356, 0.6833) },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.32609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.3551, -0.2970) },
                [2] = { offset = vector3(-0.21609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2451, -0.1870) },
                [3] = { offset = vector3(-0.10609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.1351, -0.0770) },
                [4] = { offset = vector3(0.00391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.0251, 0.0330) },
                [5] = { offset = vector3(0.11391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0849, 0.1430) },
                [6] = { offset = vector3(0.22391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.1949, 0.2530) },
                [7] = { offset = vector3(0.33391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.3049, 0.3630) },
                [8] = { offset = vector3(0.44391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.4149, 0.4730) },
                [9] = { offset = vector3(0.55391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.5249, 0.5830) },
                [10] = { offset = vector3(0.66391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.6349, 0.6930) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.32961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3578, -0.2919) },
                [2] = { offset = vector3(-0.21961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2478, -0.1819) },
                [3] = { offset = vector3(-0.10961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1378, -0.0719) },
                [4] = { offset = vector3(0.00039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0278, 0.0381) },
                [5] = { offset = vector3(0.11039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0822, 0.1481) },
                [6] = { offset = vector3(0.22039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1922, 0.2581) },
                [7] = { offset = vector3(0.33039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3022, 0.3681) },
                [8] = { offset = vector3(0.44039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4122, 0.4781) },
                [9] = { offset = vector3(0.55039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5222, 0.5881) },
                [10] = { offset = vector3(0.66039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6322, 0.6981) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.33146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3647, -0.2983) },
                [2] = { offset = vector3(-0.22146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2547, -0.1883) },
                [3] = { offset = vector3(-0.11146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1447, -0.0783) },
                [4] = { offset = vector3(-0.00146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0347, 0.0317) },
                [5] = { offset = vector3(0.10854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0753, 0.1417) },
                [6] = { offset = vector3(0.21854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1853, 0.2517) },
                [7] = { offset = vector3(0.32854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2953, 0.3617) },
                [8] = { offset = vector3(0.43854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4053, 0.4717) },
                [9] = { offset = vector3(0.54854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5153, 0.5817) },
                [10] = { offset = vector3(0.65854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6253, 0.6917) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.33024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3561, -0.3000) },
                [2] = { offset = vector3(-0.22024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2461, -0.1900) },
                [3] = { offset = vector3(-0.11024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1361, -0.0800) },
                [4] = { offset = vector3(-0.00024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0261, 0.0300) },
                [5] = { offset = vector3(0.10976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0839, 0.1400) },
                [6] = { offset = vector3(0.21976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1939, 0.2500) },
                [7] = { offset = vector3(0.32976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3039, 0.3600) },
                [8] = { offset = vector3(0.43976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4139, 0.4700) },
                [9] = { offset = vector3(0.54976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5239, 0.5800) },
                [10] = { offset = vector3(0.65976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6339, 0.6900) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.33000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3818, -0.3036) },
                [2] = { offset = vector3(-0.22000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2718, -0.1936) },
                [3] = { offset = vector3(-0.11000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1618, -0.0836) },
                [4] = { offset = vector3(0.00000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0518, 0.0264) },
                [5] = { offset = vector3(0.11000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0582, 0.1364) },
                [6] = { offset = vector3(0.22000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1682, 0.2464) },
                [7] = { offset = vector3(0.33000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2782, 0.3564) },
                [8] = { offset = vector3(0.44000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3882, 0.4664) },
                [9] = { offset = vector3(0.55000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4982, 0.5764) },
                [10] = { offset = vector3(0.66000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6082, 0.6864) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.33000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3632, -0.2968) },
                [2] = { offset = vector3(-0.22000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2532, -0.1868) },
                [3] = { offset = vector3(-0.11000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1432, -0.0768) },
                [4] = { offset = vector3(0.00000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0332, 0.0332) },
                [5] = { offset = vector3(0.11000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0768, 0.1432) },
                [6] = { offset = vector3(0.22000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1868, 0.2532) },
                [7] = { offset = vector3(0.33000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2968, 0.3632) },
                [8] = { offset = vector3(0.44000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4068, 0.4732) },
                [9] = { offset = vector3(0.55000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5168, 0.5832) },
                [10] = { offset = vector3(0.66000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6268, 0.6932) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.32982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3604, -0.2987) },
                [2] = { offset = vector3(-0.21982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2504, -0.1887) },
                [3] = { offset = vector3(-0.10982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1404, -0.0787) },
                [4] = { offset = vector3(0.00018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0304, 0.0313) },
                [5] = { offset = vector3(0.11018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0796, 0.1413) },
                [6] = { offset = vector3(0.22018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1896, 0.2513) },
                [7] = { offset = vector3(0.33018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2996, 0.3613) },
                [8] = { offset = vector3(0.44018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4096, 0.4713) },
                [9] = { offset = vector3(0.55018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5196, 0.5813) },
                [10] = { offset = vector3(0.66018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6296, 0.6913) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.33000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3593, -0.3007) },
                [2] = { offset = vector3(-0.22000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2493, -0.1907) },
                [3] = { offset = vector3(-0.11000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1393, -0.0807) },
                [4] = { offset = vector3(0.00000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0293, 0.0293) },
                [5] = { offset = vector3(0.11000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0807, 0.1393) },
                [6] = { offset = vector3(0.22000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1907, 0.2493) },
                [7] = { offset = vector3(0.33000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3007, 0.3593) },
                [8] = { offset = vector3(0.44000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4107, 0.4693) },
                [9] = { offset = vector3(0.55000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5207, 0.5793) },
                [10] = { offset = vector3(0.66000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6307, 0.6893) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.33371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3657, -0.3017) },
                [2] = { offset = vector3(-0.22371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2557, -0.1917) },
                [3] = { offset = vector3(-0.11371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1457, -0.0817) },
                [4] = { offset = vector3(-0.00371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0357, 0.0283) },
                [5] = { offset = vector3(0.10629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0743, 0.1383) },
                [6] = { offset = vector3(0.21629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1843, 0.2483) },
                [7] = { offset = vector3(0.32629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2943, 0.3583) },
                [8] = { offset = vector3(0.43629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4043, 0.4683) },
                [9] = { offset = vector3(0.54629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5143, 0.5783) },
                [10] = { offset = vector3(0.65629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6243, 0.6883) },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.33000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3857, -0.3007) },
                [2] = { offset = vector3(-0.22000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2757, -0.1907) },
                [3] = { offset = vector3(-0.11000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1657, -0.0807) },
                [4] = { offset = vector3(0.00000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0557, 0.0293) },
                [5] = { offset = vector3(0.11000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0543, 0.1393) },
                [6] = { offset = vector3(0.22000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1643, 0.2493) },
                [7] = { offset = vector3(0.33000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2743, 0.3593) },
                [8] = { offset = vector3(0.44000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3843, 0.4693) },
                [9] = { offset = vector3(0.55000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4943, 0.5793) },
                [10] = { offset = vector3(0.66000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6043, 0.6893) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.33000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3686, -0.2919) },
                [2] = { offset = vector3(-0.22000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2586, -0.1819) },
                [3] = { offset = vector3(-0.11000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1486, -0.0719) },
                [4] = { offset = vector3(0.00000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0386, 0.0381) },
                [5] = { offset = vector3(0.11000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0714, 0.1481) },
                [6] = { offset = vector3(0.22000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1814, 0.2581) },
                [7] = { offset = vector3(0.33000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2914, 0.3681) },
                [8] = { offset = vector3(0.44000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4014, 0.4781) },
                [9] = { offset = vector3(0.55000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5114, 0.5881) },
                [10] = { offset = vector3(0.66000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6214, 0.6981) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.33000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3640, -0.3059) },
                [2] = { offset = vector3(-0.22000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2540, -0.1959) },
                [3] = { offset = vector3(-0.11000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1440, -0.0859) },
                [4] = { offset = vector3(-0.00000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0340, 0.0241) },
                [5] = { offset = vector3(0.11000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0760, 0.1341) },
                [6] = { offset = vector3(0.22000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1860, 0.2441) },
                [7] = { offset = vector3(0.33000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2960, 0.3541) },
                [8] = { offset = vector3(0.44000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4060, 0.4641) },
                [9] = { offset = vector3(0.55000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5160, 0.5741) },
                [10] = { offset = vector3(0.66000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6260, 0.6841) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.33488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3744, -0.2680) },
                [2] = { offset = vector3(-0.22488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2644, -0.1580) },
                [3] = { offset = vector3(-0.11488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1544, -0.0480) },
                [4] = { offset = vector3(-0.00488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0444, 0.0620) },
                [5] = { offset = vector3(0.10512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0656, 0.1720) },
                [6] = { offset = vector3(0.21512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1756, 0.2820) },
                [7] = { offset = vector3(0.32512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2856, 0.3920) },
                [8] = { offset = vector3(0.43512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3956, 0.5020) },
                [9] = { offset = vector3(0.54512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5056, 0.6120) },
                [10] = { offset = vector3(0.65512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6156, 0.7220) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.34123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4091, -0.2890) },
                [2] = { offset = vector3(-0.23123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2991, -0.1790) },
                [3] = { offset = vector3(-0.12123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1891, -0.0690) },
                [4] = { offset = vector3(-0.01123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0791, 0.0410) },
                [5] = { offset = vector3(0.09877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0309, 0.1510) },
                [6] = { offset = vector3(0.20877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1409, 0.2610) },
                [7] = { offset = vector3(0.31877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2509, 0.3710) },
                [8] = { offset = vector3(0.42877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3609, 0.4810) },
                [9] = { offset = vector3(0.53877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4709, 0.5910) },
                [10] = { offset = vector3(0.64877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5809, 0.7010) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.32170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3896, -0.2768) },
                [2] = { offset = vector3(-0.21170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2796, -0.1668) },
                [3] = { offset = vector3(-0.10170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1696, -0.0568) },
                [4] = { offset = vector3(0.00830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0596, 0.0532) },
                [5] = { offset = vector3(0.11830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0504, 0.1632) },
                [6] = { offset = vector3(0.22830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1604, 0.2732) },
                [7] = { offset = vector3(0.33830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2704, 0.3832) },
                [8] = { offset = vector3(0.44830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3804, 0.4932) },
                [9] = { offset = vector3(0.55830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4904, 0.6032) },
                [10] = { offset = vector3(0.66830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6004, 0.7132) },
            },
            -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
            ['gunny_sniperrifle'] = {
                [1] = { offset = vector3(-0.33073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3644, -0.2760) },
                [2] = { offset = vector3(-0.22073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2544, -0.1660) },
                [3] = { offset = vector3(-0.11073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1444, -0.0560) },
                [4] = { offset = vector3(-0.00073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0344, 0.0540) },
                [5] = { offset = vector3(0.10927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0756, 0.1640) },
                [6] = { offset = vector3(0.21927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1856, 0.2740) },
                [7] = { offset = vector3(0.32927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2956, 0.3840) },
                [8] = { offset = vector3(0.43927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4056, 0.4940) },
                [9] = { offset = vector3(0.54927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5156, 0.6040) },
                [10] = { offset = vector3(0.65927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6256, 0.7140) },
            },
            -- Heavy Sniper | modelo: w_sr_heavysniper
            ['gunny_heavysniper'] = {
                [1] = { offset = vector3(-0.32951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3569, -0.2919) },
                [2] = { offset = vector3(-0.21951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2469, -0.1819) },
                [3] = { offset = vector3(-0.10951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1369, -0.0719) },
                [4] = { offset = vector3(0.00049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0269, 0.0381) },
                [5] = { offset = vector3(0.11049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0831, 0.1481) },
                [6] = { offset = vector3(0.22049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1931, 0.2581) },
                [7] = { offset = vector3(0.33049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3031, 0.3681) },
                [8] = { offset = vector3(0.44049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4131, 0.4781) },
                [9] = { offset = vector3(0.55049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5231, 0.5881) },
                [10] = { offset = vector3(0.66049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6331, 0.6981) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.33009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3628, -0.2629) },
                [2] = { offset = vector3(-0.22009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2528, -0.1529) },
                [3] = { offset = vector3(-0.11009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1428, -0.0429) },
                [4] = { offset = vector3(-0.00009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0328, 0.0671) },
                [5] = { offset = vector3(0.10991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0772, 0.1771) },
                [6] = { offset = vector3(0.21991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1872, 0.2871) },
                [7] = { offset = vector3(0.32991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2972, 0.3971) },
                [8] = { offset = vector3(0.43991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4072, 0.5071) },
                [9] = { offset = vector3(0.54991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5172, 0.6171) },
                [10] = { offset = vector3(0.65991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6272, 0.7271) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.33000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3534, -0.3027) },
                [2] = { offset = vector3(-0.22000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2434, -0.1927) },
                [3] = { offset = vector3(-0.11000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1334, -0.0827) },
                [4] = { offset = vector3(0.00000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0234, 0.0273) },
                [5] = { offset = vector3(0.11000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0866, 0.1373) },
                [6] = { offset = vector3(0.22000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1966, 0.2473) },
                [7] = { offset = vector3(0.33000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3066, 0.3573) },
                [8] = { offset = vector3(0.44000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4166, 0.4673) },
                [9] = { offset = vector3(0.55000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5266, 0.5773) },
                [10] = { offset = vector3(0.66000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6366, 0.6873) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.32992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3525, -0.2888) },
                [2] = { offset = vector3(-0.21992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2425, -0.1788) },
                [3] = { offset = vector3(-0.10992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1325, -0.0688) },
                [4] = { offset = vector3(0.00008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0225, 0.0412) },
                [5] = { offset = vector3(0.11008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0875, 0.1512) },
                [6] = { offset = vector3(0.22008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1975, 0.2612) },
                [7] = { offset = vector3(0.33008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3075, 0.3712) },
                [8] = { offset = vector3(0.44008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4175, 0.4812) },
                [9] = { offset = vector3(0.55008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5275, 0.5912) },
                [10] = { offset = vector3(0.66008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6375, 0.7012) },
            },
            -- Precision Rifle | modelo: w_sr_precisionrifle_reh
            ['gunny_precisionrifle'] = {
                [1] = { offset = vector3(-0.33073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3571, -0.2692) },
                [2] = { offset = vector3(-0.22073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2471, -0.1592) },
                [3] = { offset = vector3(-0.11073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1371, -0.0492) },
                [4] = { offset = vector3(-0.00073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0271, 0.0608) },
                [5] = { offset = vector3(0.10927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0829, 0.1708) },
                [6] = { offset = vector3(0.21927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1929, 0.2808) },
                [7] = { offset = vector3(0.32927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3029, 0.3908) },
                [8] = { offset = vector3(0.43927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4129, 0.5008) },
                [9] = { offset = vector3(0.54927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5229, 0.6108) },
                [10] = { offset = vector3(0.65927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6329, 0.7208) },
            },
            -- Heavy Revolver | modelo: w_pi_whip_revolver
            ['gunny_revolver'] = {
                [11] = { offset = vector3(-0.69000, -0.02466, 1.04670), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7095, -0.6705) },
                [12] = { offset = vector3(-0.62000, -0.02466, 1.04670), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6395, -0.6005) },
                [13] = { offset = vector3(-0.55000, -0.02466, 1.04670), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5695, -0.5305) },
                [14] = { offset = vector3(-0.48000, -0.02466, 1.04670), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4995, -0.4605) },
            },
            -- Heavy Revolver Mk II | modelo: w_pi_whip_revolvermk2
            ['gunny_revolver_mk2'] = {
                [11] = { offset = vector3(-0.68993, -0.02696, 1.04436), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7101, -0.6699) },
                [12] = { offset = vector3(-0.61993, -0.02696, 1.04436), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6401, -0.5999) },
                [13] = { offset = vector3(-0.54993, -0.02696, 1.04436), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5701, -0.5299) },
                [14] = { offset = vector3(-0.47993, -0.02696, 1.04436), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5001, -0.4599) },
            },
            -- Double Action Revolver | modelo: whip_gunprop_doubleaction
            ['gunny_doubleaction'] = {
                [11] = { offset = vector3(-0.69000, 0.00000, 0.96638), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.7117, -0.6683) },
                [12] = { offset = vector3(-0.62000, 0.00000, 0.96638), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.6417, -0.5983) },
                [13] = { offset = vector3(-0.55000, 0.00000, 0.96638), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.5717, -0.5283) },
                [14] = { offset = vector3(-0.48000, 0.00000, 0.96638), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.5017, -0.4583) },
            },
            -- Navy Revolver | modelo: whip_gunprop_navyrevolver
            ['gunny_navyrevolver'] = {
                [11] = { offset = vector3(-0.69000, 0.00000, 1.01618), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.7143, -0.6657) },
                [12] = { offset = vector3(-0.62000, 0.00000, 1.01618), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.6443, -0.5957) },
                [13] = { offset = vector3(-0.55000, 0.00000, 1.01618), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.5743, -0.5257) },
                [14] = { offset = vector3(-0.48000, 0.00000, 1.01618), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.5043, -0.4557) },
            },
            -- Marksman Pistol | modelo: w_pi_singleshot
            ['gunny_marksmanpistol'] = {
                [11] = { offset = vector3(-0.69000, -0.01367, 1.16486), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7061, -0.6739) },
                [12] = { offset = vector3(-0.62000, -0.01367, 1.16486), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6361, -0.6039) },
                [13] = { offset = vector3(-0.55000, -0.01367, 1.16486), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5661, -0.5339) },
                [14] = { offset = vector3(-0.48000, -0.01367, 1.16486), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4961, -0.4639) },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.33000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3588, -0.3012) },
                [2] = { offset = vector3(-0.22000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2488, -0.1912) },
                [3] = { offset = vector3(-0.11000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1388, -0.0812) },
                [4] = { offset = vector3(0.00000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0288, 0.0288) },
                [5] = { offset = vector3(0.11000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0812, 0.1388) },
                [6] = { offset = vector3(0.22000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1912, 0.2488) },
                [7] = { offset = vector3(0.33000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3012, 0.3588) },
                [8] = { offset = vector3(0.44000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4112, 0.4688) },
                [9] = { offset = vector3(0.55000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5212, 0.5788) },
                [10] = { offset = vector3(0.66000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6312, 0.6888) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.33024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3625, -0.2980) },
                [2] = { offset = vector3(-0.22024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2525, -0.1880) },
                [3] = { offset = vector3(-0.11024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1425, -0.0780) },
                [4] = { offset = vector3(-0.00024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0325, 0.0320) },
                [5] = { offset = vector3(0.10976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0775, 0.1420) },
                [6] = { offset = vector3(0.21976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1875, 0.2520) },
                [7] = { offset = vector3(0.32976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2975, 0.3620) },
                [8] = { offset = vector3(0.43976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4075, 0.4720) },
                [9] = { offset = vector3(0.54976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5175, 0.5820) },
                [10] = { offset = vector3(0.65976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6275, 0.6920) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [1] = { offset = vector3(-0.33000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3554, -0.3046) },
                [2] = { offset = vector3(-0.22000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2454, -0.1946) },
                [3] = { offset = vector3(-0.11000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1354, -0.0846) },
                [4] = { offset = vector3(0.00000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0254, 0.0254) },
                [5] = { offset = vector3(0.11000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0846, 0.1354) },
                [6] = { offset = vector3(0.22000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1946, 0.2454) },
                [7] = { offset = vector3(0.33000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3046, 0.3554) },
                [8] = { offset = vector3(0.44000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4146, 0.4654) },
                [9] = { offset = vector3(0.55000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5246, 0.5754) },
                [10] = { offset = vector3(0.66000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6346, 0.6854) },
            },
            -- Flare Gun | modelo: w_pi_flaregun
            ['gunny_flaregun'] = {
                [11] = { offset = vector3(-0.69000, 0.00000, 0.98273), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7115, -0.6685) },
                [12] = { offset = vector3(-0.62000, 0.00000, 0.98273), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6415, -0.5985) },
                [13] = { offset = vector3(-0.55000, 0.00000, 0.98273), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5715, -0.5285) },
                [14] = { offset = vector3(-0.48000, 0.00000, 0.98273), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5015, -0.4585) },
            },
            -- Stun Gun | modelo: w_pi_stungun
            ['gunny_stungun'] = {
                [11] = { offset = vector3(-0.69000, -0.01099, 0.94660), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.7086, -0.6714) },
                [12] = { offset = vector3(-0.62000, -0.01099, 0.94660), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.6386, -0.6014) },
                [13] = { offset = vector3(-0.55000, -0.01099, 0.94660), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.5686, -0.5314) },
                [14] = { offset = vector3(-0.48000, -0.01099, 0.94660), rot = vector3(0.0000, 90.0000, -90.0000), span = vector2(-0.4986, -0.4614) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.33000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3613, -0.2992) },
                [2] = { offset = vector3(-0.22000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2513, -0.1892) },
                [3] = { offset = vector3(-0.11000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1413, -0.0792) },
                [4] = { offset = vector3(0.00000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0312, 0.0308) },
                [5] = { offset = vector3(0.11000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0787, 0.1408) },
                [6] = { offset = vector3(0.22000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1888, 0.2508) },
                [7] = { offset = vector3(0.33000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2988, 0.3608) },
                [8] = { offset = vector3(0.44000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4088, 0.4708) },
                [9] = { offset = vector3(0.55000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5188, 0.5808) },
                [10] = { offset = vector3(0.66000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6287, 0.6908) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.33000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3525, -0.3066) },
                [2] = { offset = vector3(-0.22000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2425, -0.1966) },
                [3] = { offset = vector3(-0.11000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1325, -0.0866) },
                [4] = { offset = vector3(0.00000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0225, 0.0234) },
                [5] = { offset = vector3(0.11000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0875, 0.1334) },
                [6] = { offset = vector3(0.22000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1975, 0.2434) },
                [7] = { offset = vector3(0.33000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3075, 0.3534) },
                [8] = { offset = vector3(0.44000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4175, 0.4634) },
                [9] = { offset = vector3(0.55000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5275, 0.5734) },
                [10] = { offset = vector3(0.66000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.6375, 0.6834) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.33000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4086, -0.2514) },
                [2] = { offset = vector3(-0.22000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2986, -0.1414) },
                [3] = { offset = vector3(-0.11000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1886, -0.0314) },
                [4] = { offset = vector3(0.00000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0786, 0.0786) },
                [5] = { offset = vector3(0.11000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0314, 0.1886) },
                [6] = { offset = vector3(0.22000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1414, 0.2986) },
                [7] = { offset = vector3(0.33000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2514, 0.4086) },
                [8] = { offset = vector3(0.44000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3614, 0.5186) },
                [9] = { offset = vector3(0.55000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4714, 0.6286) },
                [10] = { offset = vector3(0.66000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.5814, 0.7386) },
            },
        },
    },
    ['nr_gunlocker_mesh'] = {
        label = 'Armário de armas (rede)',
        slotCount = 13,
        group = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 4 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'H', 'H', 'H' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'smg', 'smg', 'longa' },
        doors = {
            { model = 'nr_gunlocker_mesh_door_l', hinge = vector3(-0.5200, -0.2500, 0.0000), open = -110.0 },
            { model = 'nr_gunlocker_mesh_door_r', hinge = vector3(0.5200, -0.2500, 0.0000), open = 110.0 },
        },
        blockedSlots = {
            ['gunny_grenadelauncher'] = { 1, 10 },
        },
        weapons = {
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.42774, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4605, -0.4067) },
                [2] = { offset = vector3(-0.33274, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3655, -0.3117) },
                [3] = { offset = vector3(-0.23774, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2705, -0.2167) },
                [4] = { offset = vector3(-0.14274, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1755, -0.1217) },
                [5] = { offset = vector3(-0.04774, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0805, -0.0267) },
                [6] = { offset = vector3(0.04726, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0145, 0.0683) },
                [7] = { offset = vector3(0.14226, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1095, 0.1633) },
                [8] = { offset = vector3(0.23726, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2045, 0.2583) },
                [9] = { offset = vector3(0.33226, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2995, 0.3533) },
                [10] = { offset = vector3(0.42726, 0.08646, 0.43445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3945, 0.4483) },
                [13] = { offset = vector3(0.05948, 0.15850, 1.76461), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.6432, 1.8547) },
            },
            -- SMG Mk II | modelo: w_sb_smgmk2
            ['gunny_smg_mk2'] = {
                [11] = { offset = vector3(-0.31015, 0.15850, 1.57111), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.4539, 1.6576) },
                [12] = { offset = vector3(0.18985, 0.15850, 1.57111), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.4539, 1.6576) },
            },
            -- Micro SMG | modelo: w_sb_microsmg
            ['gunny_microsmg'] = {
                [13] = { offset = vector3(0.11727, 0.15850, 1.79999), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.6900, 1.9013) },
            },
            -- Mini SMG | modelo: w_sb_minismg
            ['gunny_minismg'] = {
                [11] = { offset = vector3(-0.31748, 0.15752, 1.49021), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.3974, 1.5722) },
                [12] = { offset = vector3(0.18252, 0.15752, 1.49021), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.3974, 1.5722) },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [13] = { offset = vector3(0.09594, 0.15679, 1.79748), rot = vector3(0.0000, -4.5000, -0.0000), span = vector2(1.6832, 1.8951) },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.42766, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4519, -0.4042) },
                [2] = { offset = vector3(-0.33266, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3569, -0.3092) },
                [3] = { offset = vector3(-0.23766, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2619, -0.2142) },
                [4] = { offset = vector3(-0.14266, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1669, -0.1192) },
                [5] = { offset = vector3(-0.04766, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0719, -0.0242) },
                [6] = { offset = vector3(0.04734, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0231, 0.0708) },
                [7] = { offset = vector3(0.14234, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1181, 0.1658) },
                [8] = { offset = vector3(0.23734, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2131, 0.2608) },
                [9] = { offset = vector3(0.33234, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3081, 0.3558) },
                [10] = { offset = vector3(0.42734, 0.08582, 0.42632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4031, 0.4508) },
                [13] = { offset = vector3(-0.09901, 0.15866, 1.79180), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.6664, 1.8842) },
            },
            -- Machine Pistol | modelo: w_sb_compactsmg
            ['gunny_machinepistol'] = {
                [11] = { offset = vector3(-0.25036, 0.15850, 1.56061), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.4814, 1.6403) },
                [12] = { offset = vector3(0.24964, 0.15850, 1.56061), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.4814, 1.6403) },
            },
            -- Tactical SMG | modelo: w_pi_pistolsmg_m31
            ['gunny_tecpistol'] = {
                [11] = { offset = vector3(-0.30487, 0.15801, 1.53082), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4142, 1.6070) },
                [12] = { offset = vector3(0.19513, 0.15801, 1.53082), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4142, 1.6070) },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.42335, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.4524, -0.3943) },
                [2] = { offset = vector3(-0.32835, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.3574, -0.2993) },
                [3] = { offset = vector3(-0.23335, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2624, -0.2043) },
                [4] = { offset = vector3(-0.13835, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.1674, -0.1093) },
                [5] = { offset = vector3(-0.04335, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.0724, -0.0143) },
                [6] = { offset = vector3(0.05165, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0226, 0.0807) },
                [7] = { offset = vector3(0.14665, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.1176, 0.1757) },
                [8] = { offset = vector3(0.24165, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.2126, 0.2707) },
                [9] = { offset = vector3(0.33665, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.3076, 0.3657) },
                [10] = { offset = vector3(0.43165, 0.08295, 0.56341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.4026, 0.4607) },
                [13] = { offset = vector3(-0.00060, 0.15459, 1.76469), rot = vector3(89.5000, 90.0000, -90.0000), span = vector2(1.6373, 1.8890) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.42711, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4553, -0.3894) },
                [2] = { offset = vector3(-0.33211, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3603, -0.2944) },
                [3] = { offset = vector3(-0.23711, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2653, -0.1994) },
                [4] = { offset = vector3(-0.14211, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1703, -0.1044) },
                [5] = { offset = vector3(-0.04711, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0753, -0.0094) },
                [6] = { offset = vector3(0.04789, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0197, 0.0856) },
                [7] = { offset = vector3(0.14289, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1147, 0.1806) },
                [8] = { offset = vector3(0.23789, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2097, 0.2756) },
                [9] = { offset = vector3(0.33289, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3047, 0.3706) },
                [10] = { offset = vector3(0.42789, 0.11557, 0.45995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3997, 0.4656) },
                [13] = { offset = vector3(-0.12843, 0.15811, 1.79219), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.7057, 1.8926) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.42774, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4609, -0.3945) },
                [2] = { offset = vector3(-0.33274, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3659, -0.2995) },
                [3] = { offset = vector3(-0.23774, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2709, -0.2045) },
                [4] = { offset = vector3(-0.14274, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1759, -0.1095) },
                [5] = { offset = vector3(-0.04774, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0809, -0.0145) },
                [6] = { offset = vector3(0.04726, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0141, 0.0805) },
                [7] = { offset = vector3(0.14226, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1091, 0.1755) },
                [8] = { offset = vector3(0.23726, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2041, 0.2705) },
                [9] = { offset = vector3(0.33226, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2991, 0.3655) },
                [10] = { offset = vector3(0.42726, 0.07929, 0.46131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3941, 0.4605) },
                [13] = { offset = vector3(0.01365, 0.15850, 1.80026), rot = vector3(0.0000, 2.0000, -0.0000), span = vector2(1.6742, 1.8864) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [13] = { offset = vector3(0.01387, 0.15874, 1.80635), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.6784, 1.8566) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [13] = { offset = vector3(0.01522, 0.16024, 1.80827), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.6972, 1.9068) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.42750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4607, -0.3943) },
                [2] = { offset = vector3(-0.33250, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3657, -0.2993) },
                [3] = { offset = vector3(-0.23750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2707, -0.2043) },
                [4] = { offset = vector3(-0.14250, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1757, -0.1093) },
                [5] = { offset = vector3(-0.04750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0807, -0.0143) },
                [6] = { offset = vector3(0.04750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0143, 0.0807) },
                [7] = { offset = vector3(0.14250, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1093, 0.1757) },
                [8] = { offset = vector3(0.23750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2043, 0.2707) },
                [9] = { offset = vector3(0.33250, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2993, 0.3657) },
                [10] = { offset = vector3(0.42750, 0.07182, 0.46375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3943, 0.4607) },
                [13] = { offset = vector3(-0.05071, 0.15850, 1.77329), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.6337, 1.8771) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.43034, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4609, -0.3992) },
                [2] = { offset = vector3(-0.33534, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3659, -0.3042) },
                [3] = { offset = vector3(-0.24034, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2709, -0.2092) },
                [4] = { offset = vector3(-0.14534, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1759, -0.1142) },
                [5] = { offset = vector3(-0.05034, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0809, -0.0192) },
                [6] = { offset = vector3(0.04466, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0141, 0.0758) },
                [7] = { offset = vector3(0.13966, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1091, 0.1708) },
                [8] = { offset = vector3(0.23466, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2041, 0.2658) },
                [9] = { offset = vector3(0.32966, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2991, 0.3608) },
                [10] = { offset = vector3(0.42466, 0.07628, 0.46332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3941, 0.4558) },
                [13] = { offset = vector3(-0.07049, 0.15839, 1.81522), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.6792, 1.9176) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.42750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4568, -0.3982) },
                [2] = { offset = vector3(-0.33250, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3618, -0.3032) },
                [3] = { offset = vector3(-0.23750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2668, -0.2082) },
                [4] = { offset = vector3(-0.14250, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1718, -0.1132) },
                [5] = { offset = vector3(-0.04750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0768, -0.0182) },
                [6] = { offset = vector3(0.04750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0182, 0.0768) },
                [7] = { offset = vector3(0.14250, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1132, 0.1718) },
                [8] = { offset = vector3(0.23750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2082, 0.2668) },
                [9] = { offset = vector3(0.33250, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3032, 0.3618) },
                [10] = { offset = vector3(0.42750, 0.10160, 0.48963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3982, 0.4568) },
                [13] = { offset = vector3(-0.04627, 0.16021, 1.77794), rot = vector3(0.0000, -3.5000, -0.0000), span = vector2(1.6676, 1.9071) },
            },
            -- Compact Rifle | modelo: w_ar_assaultrifle_smg
            ['gunny_compactrifle'] = {
                [11] = { offset = vector3(-0.37959, 0.15362, 1.48899), rot = vector3(0.0000, -3.5000, -0.0000), span = vector2(1.4053, 1.6075) },
                [12] = { offset = vector3(0.12041, 0.15362, 1.48899), rot = vector3(0.0000, -3.5000, -0.0000), span = vector2(1.4053, 1.6075) },
                [13] = { offset = vector3(-0.14463, 0.15801, 1.79789), rot = vector3(0.0000, 4.0000, -0.0000), span = vector2(1.7244, 1.8972) },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.42774, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4834, -0.3984) },
                [2] = { offset = vector3(-0.33274, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3884, -0.3034) },
                [3] = { offset = vector3(-0.23774, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2934, -0.2084) },
                [4] = { offset = vector3(-0.14274, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1984, -0.1134) },
                [5] = { offset = vector3(-0.04774, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1034, -0.0184) },
                [6] = { offset = vector3(0.04726, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0084, 0.0766) },
                [7] = { offset = vector3(0.14226, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0866, 0.1716) },
                [8] = { offset = vector3(0.23726, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1816, 0.2666) },
                [9] = { offset = vector3(0.33226, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2766, 0.3616) },
                [10] = { offset = vector3(0.42726, 0.09965, 0.48572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3716, 0.4566) },
                [13] = { offset = vector3(0.00337, 0.15634, 1.81948), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.7088, 1.9032) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.42872, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4673, -0.3906) },
                [2] = { offset = vector3(-0.33372, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3723, -0.2956) },
                [3] = { offset = vector3(-0.23872, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2773, -0.2006) },
                [4] = { offset = vector3(-0.14372, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1823, -0.1056) },
                [5] = { offset = vector3(-0.04872, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0873, -0.0106) },
                [6] = { offset = vector3(0.04628, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0077, 0.0844) },
                [7] = { offset = vector3(0.14128, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1027, 0.1794) },
                [8] = { offset = vector3(0.23628, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1977, 0.2744) },
                [9] = { offset = vector3(0.33128, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2927, 0.3694) },
                [10] = { offset = vector3(0.42628, 0.07035, 0.44910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3877, 0.4644) },
                [13] = { offset = vector3(-0.05948, 0.15850, 1.80450), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.6628, 1.8781) },
            },
            -- Service Carbine | modelo: w_ar_carbinerifle_reh
            ['gunny_tacticalrifle'] = {
                [1] = { offset = vector3(-0.42726, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4551, -0.3941) },
                [2] = { offset = vector3(-0.33226, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3601, -0.2991) },
                [3] = { offset = vector3(-0.23726, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2651, -0.2041) },
                [4] = { offset = vector3(-0.14226, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1701, -0.1091) },
                [5] = { offset = vector3(-0.04726, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0751, -0.0141) },
                [6] = { offset = vector3(0.04774, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0199, 0.0809) },
                [7] = { offset = vector3(0.14274, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1149, 0.1759) },
                [8] = { offset = vector3(0.23774, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2099, 0.2709) },
                [9] = { offset = vector3(0.33274, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3049, 0.3659) },
                [10] = { offset = vector3(0.42774, 0.07709, 0.46082), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3999, 0.4609) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.42750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4615, -0.4034) },
                [2] = { offset = vector3(-0.33250, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3665, -0.3084) },
                [3] = { offset = vector3(-0.23750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2715, -0.2134) },
                [4] = { offset = vector3(-0.14250, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1765, -0.1184) },
                [5] = { offset = vector3(-0.04750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0815, -0.0234) },
                [6] = { offset = vector3(0.04750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0135, 0.0716) },
                [7] = { offset = vector3(0.14250, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1085, 0.1666) },
                [8] = { offset = vector3(0.23750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2035, 0.2616) },
                [9] = { offset = vector3(0.33250, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2985, 0.3566) },
                [10] = { offset = vector3(0.42750, 0.10711, 0.43562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3935, 0.4516) },
                [13] = { offset = vector3(-0.08117, 0.15850, 1.75803), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.6655, 1.8455) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.43263, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4722, -0.3657) },
                [2] = { offset = vector3(-0.33763, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3772, -0.2707) },
                [3] = { offset = vector3(-0.24263, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2822, -0.1757) },
                [4] = { offset = vector3(-0.14763, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1872, -0.0807) },
                [5] = { offset = vector3(-0.05263, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0922, 0.0143) },
                [6] = { offset = vector3(0.04237, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0028, 0.1093) },
                [7] = { offset = vector3(0.13737, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0978, 0.2043) },
                [8] = { offset = vector3(0.23237, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1928, 0.2993) },
                [9] = { offset = vector3(0.32737, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2878, 0.3943) },
                [10] = { offset = vector3(0.42237, 0.10492, 0.44715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3828, 0.4893) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.42457, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4924, -0.3796) },
                [2] = { offset = vector3(-0.32957, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3974, -0.2846) },
                [3] = { offset = vector3(-0.23457, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3024, -0.1896) },
                [4] = { offset = vector3(-0.13957, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2074, -0.0946) },
                [5] = { offset = vector3(-0.04457, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1124, 0.0004) },
                [6] = { offset = vector3(0.05043, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0174, 0.0954) },
                [7] = { offset = vector3(0.14543, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0776, 0.1904) },
                [8] = { offset = vector3(0.24043, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1726, 0.2854) },
                [9] = { offset = vector3(0.33543, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2676, 0.3804) },
                [10] = { offset = vector3(0.43043, 0.09281, 0.42469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3626, 0.4754) },
                [13] = { offset = vector3(-0.10330, 0.14413, 1.80191), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.6848, 1.9107) },
            },
            -- Gusenberg Sweeper | modelo: w_sb_gusenberg
            ['gunny_gusenberg'] = {
                [1] = { offset = vector3(-0.42750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4441, -0.4104) },
                [2] = { offset = vector3(-0.33250, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3491, -0.3154) },
                [3] = { offset = vector3(-0.23750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2541, -0.2204) },
                [4] = { offset = vector3(-0.14250, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1591, -0.1254) },
                [5] = { offset = vector3(-0.04750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0641, -0.0304) },
                [6] = { offset = vector3(0.04750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0309, 0.0646) },
                [7] = { offset = vector3(0.14250, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1259, 0.1596) },
                [8] = { offset = vector3(0.23750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2209, 0.2546) },
                [9] = { offset = vector3(0.33250, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3159, 0.3496) },
                [10] = { offset = vector3(0.42750, 0.08012, 0.42811), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4109, 0.4446) },
                [13] = { offset = vector3(-0.13393, 0.15874, 1.81495), rot = vector3(0.0000, 5.0000, -0.0000), span = vector2(1.7058, 1.8873) },
            },
            -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
            ['gunny_sniperrifle'] = {
                [1] = { offset = vector3(-0.42823, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4619, -0.3735) },
                [2] = { offset = vector3(-0.33323, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3669, -0.2785) },
                [3] = { offset = vector3(-0.23823, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2719, -0.1835) },
                [4] = { offset = vector3(-0.14323, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1769, -0.0885) },
                [5] = { offset = vector3(-0.04823, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0819, 0.0065) },
                [6] = { offset = vector3(0.04677, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0131, 0.1015) },
                [7] = { offset = vector3(0.14177, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1081, 0.1965) },
                [8] = { offset = vector3(0.23677, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2031, 0.2915) },
                [9] = { offset = vector3(0.33177, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2981, 0.3865) },
                [10] = { offset = vector3(0.42677, 0.06464, 0.41590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3931, 0.4815) },
            },
            -- Heavy Sniper | modelo: w_sr_heavysniper
            ['gunny_heavysniper'] = {
                [1] = { offset = vector3(-0.42701, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4544, -0.3894) },
                [2] = { offset = vector3(-0.33201, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3594, -0.2944) },
                [3] = { offset = vector3(-0.23701, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2644, -0.1994) },
                [4] = { offset = vector3(-0.14201, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1694, -0.1044) },
                [5] = { offset = vector3(-0.04701, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0744, -0.0094) },
                [6] = { offset = vector3(0.04799, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0206, 0.0856) },
                [7] = { offset = vector3(0.14299, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1156, 0.1806) },
                [8] = { offset = vector3(0.23799, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2106, 0.2756) },
                [9] = { offset = vector3(0.33299, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3056, 0.3706) },
                [10] = { offset = vector3(0.42799, 0.10990, 0.40613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4006, 0.4656) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.42759, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4603, -0.3604) },
                [2] = { offset = vector3(-0.33259, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3653, -0.2654) },
                [3] = { offset = vector3(-0.23759, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2703, -0.1704) },
                [4] = { offset = vector3(-0.14259, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1753, -0.0754) },
                [5] = { offset = vector3(-0.04759, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0803, 0.0196) },
                [6] = { offset = vector3(0.04741, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0147, 0.1146) },
                [7] = { offset = vector3(0.14241, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1097, 0.2096) },
                [8] = { offset = vector3(0.23741, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2047, 0.3046) },
                [9] = { offset = vector3(0.33241, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2997, 0.3996) },
                [10] = { offset = vector3(0.42741, 0.10683, 0.40230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3947, 0.4946) },
                [13] = { offset = vector3(-0.13484, 0.15859, 1.78814), rot = vector3(0.0000, 1.5000, -0.0000), span = vector2(1.6854, 1.8849) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.42750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4509, -0.4002) },
                [2] = { offset = vector3(-0.33250, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3559, -0.3052) },
                [3] = { offset = vector3(-0.23750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2609, -0.2102) },
                [4] = { offset = vector3(-0.14250, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1659, -0.1152) },
                [5] = { offset = vector3(-0.04750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0709, -0.0202) },
                [6] = { offset = vector3(0.04750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0241, 0.0748) },
                [7] = { offset = vector3(0.14250, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1191, 0.1698) },
                [8] = { offset = vector3(0.23750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2141, 0.2648) },
                [9] = { offset = vector3(0.33250, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3091, 0.3598) },
                [10] = { offset = vector3(0.42750, 0.10614, 0.45350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4041, 0.4548) },
                [13] = { offset = vector3(-0.10082, 0.15850, 1.78642), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.7018, 1.8660) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.42750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4501, -0.3864) },
                [2] = { offset = vector3(-0.33250, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3551, -0.2914) },
                [3] = { offset = vector3(-0.23750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2601, -0.1964) },
                [4] = { offset = vector3(-0.14250, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1651, -0.1014) },
                [5] = { offset = vector3(-0.04750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0701, -0.0064) },
                [6] = { offset = vector3(0.04750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0249, 0.0886) },
                [7] = { offset = vector3(0.14250, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1199, 0.1836) },
                [8] = { offset = vector3(0.23750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2149, 0.2786) },
                [9] = { offset = vector3(0.33250, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3099, 0.3736) },
                [10] = { offset = vector3(0.42750, 0.10261, 0.44724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4049, 0.4686) },
                [13] = { offset = vector3(-0.02721, 0.15842, 1.81035), rot = vector3(0.0000, 6.0000, -0.0000), span = vector2(1.7259, 1.8968) },
            },
            -- Precision Rifle | modelo: w_sr_precisionrifle_reh
            ['gunny_precisionrifle'] = {
                [1] = { offset = vector3(-0.42823, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4546, -0.3667) },
                [2] = { offset = vector3(-0.33323, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3596, -0.2717) },
                [3] = { offset = vector3(-0.23823, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2646, -0.1767) },
                [4] = { offset = vector3(-0.14323, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1696, -0.0817) },
                [5] = { offset = vector3(-0.04823, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0746, 0.0133) },
                [6] = { offset = vector3(0.04677, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0204, 0.1083) },
                [7] = { offset = vector3(0.14177, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1154, 0.2033) },
                [8] = { offset = vector3(0.23677, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2104, 0.2983) },
                [9] = { offset = vector3(0.33177, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3054, 0.3933) },
                [10] = { offset = vector3(0.42677, 0.08808, 0.41687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4004, 0.4883) },
            },
            -- Assault Shotgun | modelo: w_sg_assaultshotgun
            ['gunny_assaultshotgun'] = {
                [1] = { offset = vector3(-0.42848, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4578, -0.3884) },
                [2] = { offset = vector3(-0.33348, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3628, -0.2934) },
                [3] = { offset = vector3(-0.23848, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2678, -0.1984) },
                [4] = { offset = vector3(-0.14348, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1728, -0.1034) },
                [5] = { offset = vector3(-0.04848, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0778, -0.0084) },
                [6] = { offset = vector3(0.04652, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0172, 0.0866) },
                [7] = { offset = vector3(0.14152, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1122, 0.1816) },
                [8] = { offset = vector3(0.23652, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2072, 0.2766) },
                [9] = { offset = vector3(0.33152, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3022, 0.3716) },
                [10] = { offset = vector3(0.42652, 0.07182, 0.39441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3972, 0.4666) },
            },
            -- Heavy Shotgun | modelo: w_sg_heavyshotgun
            ['gunny_heavyshotgun'] = {
                [1] = { offset = vector3(-0.42774, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4507, -0.3941) },
                [2] = { offset = vector3(-0.33274, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3557, -0.2991) },
                [3] = { offset = vector3(-0.23774, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2607, -0.2041) },
                [4] = { offset = vector3(-0.14274, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1657, -0.1091) },
                [5] = { offset = vector3(-0.04774, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0707, -0.0141) },
                [6] = { offset = vector3(0.04726, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0243, 0.0809) },
                [7] = { offset = vector3(0.14226, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1193, 0.1759) },
                [8] = { offset = vector3(0.23726, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2143, 0.2709) },
                [9] = { offset = vector3(0.33226, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3093, 0.3659) },
                [10] = { offset = vector3(0.42726, 0.12177, 0.45789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4043, 0.4609) },
                [13] = { offset = vector3(-0.10080, 0.15948, 1.78153), rot = vector3(0.0000, 3.0000, -0.0000), span = vector2(1.7060, 1.8767) },
            },
            -- Sweeper Shotgun | modelo: w_sg_sweeper
            ['gunny_autoshotgun'] = {
                [11] = { offset = vector3(-0.28559, 0.14608, 1.53589), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4513, 1.6275) },
                [12] = { offset = vector3(0.21441, 0.14608, 1.53589), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.4513, 1.6275) },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.42750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4563, -0.3987) },
                [2] = { offset = vector3(-0.33250, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3613, -0.3037) },
                [3] = { offset = vector3(-0.23750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2663, -0.2087) },
                [4] = { offset = vector3(-0.14250, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1713, -0.1137) },
                [5] = { offset = vector3(-0.04750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0763, -0.0187) },
                [6] = { offset = vector3(0.04750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0187, 0.0763) },
                [7] = { offset = vector3(0.14250, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1137, 0.1713) },
                [8] = { offset = vector3(0.23750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2087, 0.2663) },
                [9] = { offset = vector3(0.33250, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3037, 0.3613) },
                [10] = { offset = vector3(0.42750, 0.08808, 0.45794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3987, 0.4563) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.42750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4597, -0.3953) },
                [2] = { offset = vector3(-0.33250, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3647, -0.3003) },
                [3] = { offset = vector3(-0.23750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2697, -0.2053) },
                [4] = { offset = vector3(-0.14250, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1747, -0.1103) },
                [5] = { offset = vector3(-0.04750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0797, -0.0153) },
                [6] = { offset = vector3(0.04750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0153, 0.0797) },
                [7] = { offset = vector3(0.14250, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1103, 0.1747) },
                [8] = { offset = vector3(0.23750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2053, 0.2697) },
                [9] = { offset = vector3(0.33250, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3003, 0.3647) },
                [10] = { offset = vector3(0.42750, 0.08051, 0.44129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3953, 0.4597) },
                [13] = { offset = vector3(-0.11433, 0.15874, 1.80346), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.6934, 1.8701) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [13] = { offset = vector3(-0.16216, 0.15850, 1.82171), rot = vector3(0.0000, 0.5000, -0.0000), span = vector2(1.7610, 1.8825) },
            },
            -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
            ['gunny_bullpupshotgun'] = {
                [13] = { offset = vector3(0.01256, 0.15826, 1.82341), rot = vector3(0.0000, 2.5000, -0.0000), span = vector2(1.6861, 1.9145) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.42750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4587, -0.3967) },
                [2] = { offset = vector3(-0.33250, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3638, -0.3017) },
                [3] = { offset = vector3(-0.23750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2687, -0.2067) },
                [4] = { offset = vector3(-0.14250, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1737, -0.1117) },
                [5] = { offset = vector3(-0.04750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0787, -0.0167) },
                [6] = { offset = vector3(0.04750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0162, 0.0783) },
                [7] = { offset = vector3(0.14250, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1113, 0.1733) },
                [8] = { offset = vector3(0.23750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2063, 0.2683) },
                [9] = { offset = vector3(0.33250, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3013, 0.3633) },
                [10] = { offset = vector3(0.42750, 0.07807, 0.43396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3962, 0.4583) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.42750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4500, -0.4041) },
                [2] = { offset = vector3(-0.33250, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3550, -0.3091) },
                [3] = { offset = vector3(-0.23750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2600, -0.2141) },
                [4] = { offset = vector3(-0.14250, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1650, -0.1191) },
                [5] = { offset = vector3(-0.04750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0700, -0.0241) },
                [6] = { offset = vector3(0.04750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0250, 0.0709) },
                [7] = { offset = vector3(0.14250, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1200, 0.1659) },
                [8] = { offset = vector3(0.23750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2150, 0.2609) },
                [9] = { offset = vector3(0.33250, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3100, 0.3559) },
                [10] = { offset = vector3(0.42750, 0.06596, 0.39734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4050, 0.4509) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.42774, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5064, -0.3491) },
                [2] = { offset = vector3(-0.33274, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4114, -0.2541) },
                [3] = { offset = vector3(-0.23774, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3164, -0.1591) },
                [4] = { offset = vector3(-0.14274, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2214, -0.0641) },
                [5] = { offset = vector3(-0.04774, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1264, 0.0309) },
                [6] = { offset = vector3(0.04726, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0314, 0.1259) },
                [7] = { offset = vector3(0.14226, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0636, 0.2209) },
                [8] = { offset = vector3(0.23726, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1586, 0.3159) },
                [9] = { offset = vector3(0.33226, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2536, 0.4109) },
                [10] = { offset = vector3(0.42726, 0.10126, 0.40320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3486, 0.5059) },
                [13] = { offset = vector3(-0.06356, 0.13339, 1.77641), rot = vector3(0.0000, -1.0000, -0.0000), span = vector2(1.6831, 1.8945) },
            },
        },
    },
    ['nr_gunlocker_steel'] = {
        label = 'Armário de armas (aço)',
        slotCount = 14,
        group = { 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 4, 5, 6 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'V', 'PS', 'PS', 'PS', 'PS', 'PS', 'PS', 'PS', 'PS' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'pistola', 'pistola', 'pistola', 'pistola', 'smg', 'smg', 'smg', 'smg' },
        doors = {
            { model = 'nr_gunlocker_steel_door_l', hinge = vector3(-0.4000, -0.2200, 0.0000), open = -100.0 },
            { model = 'nr_gunlocker_steel_door_r', hinge = vector3(0.4000, -0.2200, 0.0000), open = 100.0 },
        },
        weapons = {
            -- Pistol | modelo: w_pi_pistol
            ['gunny_pistol'] = {
                [7] = { offset = vector3(-0.26501, 0.03976, 1.49182), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3212, -0.1888) },
                [8] = { offset = vector3(-0.09501, 0.03976, 1.49182), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1512, -0.0188) },
                [9] = { offset = vector3(0.07499, 0.03976, 1.49182), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0188, 0.1512) },
                [10] = { offset = vector3(0.24499, 0.03976, 1.49182), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1888, 0.3212) },
            },
            -- Pistol Mk II | modelo: w_pi_pistolmk2
            ['gunny_pistol_mk2'] = {
                [7] = { offset = vector3(-0.26646, 0.04141, 1.49201), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3220, -0.1880) },
                [8] = { offset = vector3(-0.09646, 0.04141, 1.49201), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1520, -0.0180) },
                [9] = { offset = vector3(0.07354, 0.04141, 1.49201), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0180, 0.1520) },
                [10] = { offset = vector3(0.24354, 0.04141, 1.49201), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1880, 0.3220) },
            },
            -- Combat Pistol | modelo: w_pi_combatpistol
            ['gunny_combatpistol'] = {
                [7] = { offset = vector3(-0.27111, 0.03976, 1.46594), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3229, -0.1871) },
                [8] = { offset = vector3(-0.10111, 0.03976, 1.46594), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1529, -0.0171) },
                [9] = { offset = vector3(0.06889, 0.03976, 1.46594), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0171, 0.1529) },
                [10] = { offset = vector3(0.23889, 0.03976, 1.46594), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1871, 0.3229) },
            },
            -- AP Pistol | modelo: w_pi_appistol
            ['gunny_appistol'] = {
                [7] = { offset = vector3(-0.26257, 0.03976, 1.51232), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3148, -0.1952) },
                [8] = { offset = vector3(-0.09257, 0.03976, 1.51232), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1448, -0.0252) },
                [9] = { offset = vector3(0.07743, 0.03976, 1.51232), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0252, 0.1448) },
                [10] = { offset = vector3(0.24743, 0.03976, 1.51232), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1952, 0.3148) },
            },
            -- Pistol .50 | modelo: w_pi_pistol50
            ['gunny_pistol50'] = {
                [7] = { offset = vector3(-0.28479, 0.04000, 1.55041), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3365, -0.1735) },
                [8] = { offset = vector3(-0.11479, 0.04000, 1.55041), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1665, -0.0035) },
                [9] = { offset = vector3(0.05521, 0.04000, 1.55041), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0035, 0.1665) },
                [10] = { offset = vector3(0.22521, 0.04000, 1.55041), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1735, 0.3365) },
            },
            -- SNS Pistol | modelo: w_pi_sns_pistol
            ['gunny_snspistol'] = {
                [7] = { offset = vector3(-0.26867, 0.03976, 1.42004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3175, -0.1925) },
                [8] = { offset = vector3(-0.09867, 0.03976, 1.42004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1475, -0.0225) },
                [9] = { offset = vector3(0.07133, 0.03976, 1.42004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0225, 0.1475) },
                [10] = { offset = vector3(0.24133, 0.03976, 1.42004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1925, 0.3175) },
            },
            -- SNS Pistol Mk II | modelo: w_pi_sns_pistolmk2
            ['gunny_snspistol_mk2'] = {
                [7] = { offset = vector3(-0.26818, 0.04171, 1.42053), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3180, -0.1920) },
                [8] = { offset = vector3(-0.09818, 0.04171, 1.42053), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1480, -0.0220) },
                [9] = { offset = vector3(0.07182, 0.04171, 1.42053), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0220, 0.1480) },
                [10] = { offset = vector3(0.24182, 0.04171, 1.42053), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1920, 0.3180) },
            },
            -- Heavy Pistol | modelo: w_pi_whip_heavypistol
            ['gunny_heavypistol'] = {
                [7] = { offset = vector3(-0.27269, 0.04273, 1.48937), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3257, -0.1843) },
                [8] = { offset = vector3(-0.10269, 0.04273, 1.48937), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1557, -0.0143) },
                [9] = { offset = vector3(0.06731, 0.04273, 1.48937), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0143, 0.1557) },
                [10] = { offset = vector3(0.23731, 0.04273, 1.48937), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1843, 0.3257) },
            },
            -- Vintage Pistol | modelo: w_pi_vintage_pistol
            ['gunny_vintagepistol'] = {
                [7] = { offset = vector3(-0.26867, 0.03927, 1.51477), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3175, -0.1925) },
                [8] = { offset = vector3(-0.09867, 0.03927, 1.51477), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1475, -0.0225) },
                [9] = { offset = vector3(0.07133, 0.03927, 1.51477), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0225, 0.1475) },
                [10] = { offset = vector3(0.24133, 0.03927, 1.51477), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1925, 0.3175) },
            },
            -- Ceramic Pistol | modelo: w_pi_ceramic_pistol
            ['gunny_ceramicpistol'] = {
                [7] = { offset = vector3(-0.26799, 0.03981, 1.45046), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3162, -0.1938) },
                [8] = { offset = vector3(-0.09799, 0.03981, 1.45046), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1462, -0.0238) },
                [9] = { offset = vector3(0.07201, 0.03981, 1.45046), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0238, 0.1462) },
                [10] = { offset = vector3(0.24201, 0.03981, 1.45046), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1938, 0.3162) },
            },
            -- Perico Pistol | modelo: w_pi_singleshoth4
            ['gunny_gadgetpistol'] = {
                [7] = { offset = vector3(-0.26892, 0.04024, 1.56115), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3143, -0.1957) },
                [8] = { offset = vector3(-0.09892, 0.04024, 1.56115), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1443, -0.0257) },
                [9] = { offset = vector3(0.07108, 0.04024, 1.56115), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0257, 0.1443) },
                [10] = { offset = vector3(0.24108, 0.04024, 1.56115), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1957, 0.3143) },
            },
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.30000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3327, -0.2790) },
                [2] = { offset = vector3(-0.18000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2127, -0.1590) },
                [3] = { offset = vector3(-0.06000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0927, -0.0390) },
                [4] = { offset = vector3(0.06000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0273, 0.0810) },
                [5] = { offset = vector3(0.18000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1473, 0.2010) },
                [6] = { offset = vector3(0.30000, 0.06272, 0.41445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2673, 0.3210) },
                [11] = { offset = vector3(0.19193, 0.05586, 1.44525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1045, 0.3155), on = 1 },
                [12] = { offset = vector3(0.19193, 0.05586, 0.64525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1045, 0.3155), on = 1 },
                [13] = { offset = vector3(-0.22807, 0.05586, 1.44525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3155, -0.1045), on = 2 },
                [14] = { offset = vector3(-0.22807, 0.05586, 0.64525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3155, -0.1045), on = 2 },
            },
            -- SMG Mk II | modelo: w_sb_smgmk2
            ['gunny_smg_mk2'] = {
                [11] = { offset = vector3(0.19315, 0.05513, 1.35004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1038, 0.3162), on = 1 },
                [12] = { offset = vector3(0.19315, 0.05513, 0.55004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1038, 0.3162), on = 1 },
                [13] = { offset = vector3(-0.22685, 0.05513, 1.35004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3162, -0.1038), on = 2 },
                [14] = { offset = vector3(-0.22685, 0.05513, 0.55004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3162, -0.1038), on = 2 },
            },
            -- Micro SMG | modelo: w_sb_microsmg
            ['gunny_microsmg'] = {
                [11] = { offset = vector3(0.19779, 0.05000, 1.28314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1123, 0.3077), on = 1 },
                [12] = { offset = vector3(0.19779, 0.05000, 0.48314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1123, 0.3077), on = 1 },
                [13] = { offset = vector3(-0.22221, 0.05000, 1.28314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3077, -0.1123), on = 2 },
                [14] = { offset = vector3(-0.22221, 0.05000, 0.48314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3077, -0.1123), on = 2 },
            },
            -- Mini SMG | modelo: w_sb_minismg
            ['gunny_minismg'] = {
                [11] = { offset = vector3(0.20463, 0.04097, 1.26459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1226, 0.2974), on = 1 },
                [12] = { offset = vector3(0.20463, 0.04097, 0.46459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1226, 0.2974), on = 1 },
                [13] = { offset = vector3(-0.21537, 0.04097, 1.26459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2974, -0.1226), on = 2 },
                [14] = { offset = vector3(-0.21537, 0.04097, 0.46459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2974, -0.1226), on = 2 },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.29829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3251, -0.2749) },
                [2] = { offset = vector3(-0.17829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2051, -0.1549) },
                [3] = { offset = vector3(-0.05829, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0851, -0.0349) },
                [4] = { offset = vector3(0.06171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0349, 0.0851) },
                [5] = { offset = vector3(0.18171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1549, 0.2051) },
                [6] = { offset = vector3(0.30171, 0.03050, 0.45205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2749, 0.3251) },
                [11] = { offset = vector3(0.19901, 0.05171, 1.31293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1087, 0.3113), on = 1 },
                [12] = { offset = vector3(0.19901, 0.05171, 0.51293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1087, 0.3113), on = 1 },
                [13] = { offset = vector3(-0.22099, 0.05171, 1.31293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3113, -0.1087), on = 2 },
                [14] = { offset = vector3(-0.22099, 0.05171, 0.51293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3113, -0.1087), on = 2 },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.30016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3244, -0.2767) },
                [2] = { offset = vector3(-0.18016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2044, -0.1567) },
                [3] = { offset = vector3(-0.06016, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0844, -0.0367) },
                [4] = { offset = vector3(0.05984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0356, 0.0833) },
                [5] = { offset = vector3(0.17984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1556, 0.2033) },
                [6] = { offset = vector3(0.29984, 0.05612, 0.40632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2756, 0.3233) },
                [11] = { offset = vector3(0.18960, 0.05035, 1.42632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1062, 0.3138), on = 1 },
                [12] = { offset = vector3(0.18960, 0.05035, 0.62632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1062, 0.3138), on = 1 },
                [13] = { offset = vector3(-0.23040, 0.05035, 1.42632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3138, -0.1062), on = 2 },
                [14] = { offset = vector3(-0.23040, 0.05035, 0.62632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3138, -0.1062), on = 2 },
            },
            -- Machine Pistol | modelo: w_sb_compactsmg
            ['gunny_machinepistol'] = {
                [11] = { offset = vector3(0.20023, 0.05146, 1.25775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1299, 0.2901), on = 1 },
                [12] = { offset = vector3(0.20023, 0.05146, 0.45775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1299, 0.2901), on = 1 },
                [13] = { offset = vector3(-0.21977, 0.05146, 1.25775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2901, -0.1299), on = 2 },
                [14] = { offset = vector3(-0.21977, 0.05146, 0.45775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2901, -0.1299), on = 2 },
            },
            -- Tactical SMG | modelo: w_pi_pistolsmg_m31
            ['gunny_tecpistol'] = {
                [11] = { offset = vector3(0.19047, 0.06001, 1.25531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1133, 0.3067), on = 1 },
                [12] = { offset = vector3(0.19047, 0.06001, 0.45531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1133, 0.3067), on = 1 },
                [13] = { offset = vector3(-0.22953, 0.06001, 1.25531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3067, -0.1133), on = 2 },
                [14] = { offset = vector3(-0.22953, 0.06001, 0.45531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3067, -0.1133), on = 2 },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.29609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.3251, -0.2670) },
                [2] = { offset = vector3(-0.17609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2051, -0.1470) },
                [3] = { offset = vector3(-0.05609, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.0851, -0.0270) },
                [4] = { offset = vector3(0.06391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0349, 0.0930) },
                [5] = { offset = vector3(0.18391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.1549, 0.2130) },
                [6] = { offset = vector3(0.30391, 0.06295, 0.54341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.2749, 0.3330) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.29961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3278, -0.2619) },
                [2] = { offset = vector3(-0.17961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2078, -0.1419) },
                [3] = { offset = vector3(-0.05961, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0878, -0.0219) },
                [4] = { offset = vector3(0.06039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0322, 0.0981) },
                [5] = { offset = vector3(0.18039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1522, 0.2181) },
                [6] = { offset = vector3(0.30039, 0.09574, 0.43995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2722, 0.3381) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.30146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3347, -0.2683) },
                [2] = { offset = vector3(-0.18146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2147, -0.1483) },
                [3] = { offset = vector3(-0.06146, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0947, -0.0283) },
                [4] = { offset = vector3(0.05854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0253, 0.0917) },
                [5] = { offset = vector3(0.17854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1453, 0.2117) },
                [6] = { offset = vector3(0.29854, 0.06109, 0.44131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2653, 0.3317) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.30024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3261, -0.2700) },
                [2] = { offset = vector3(-0.18024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2061, -0.1500) },
                [3] = { offset = vector3(-0.06024, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0861, -0.0300) },
                [4] = { offset = vector3(0.05976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0339, 0.0900) },
                [5] = { offset = vector3(0.17976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1539, 0.2100) },
                [6] = { offset = vector3(0.29976, 0.04197, 0.38418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2739, 0.3300) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.30000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3518, -0.2736) },
                [2] = { offset = vector3(-0.18000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2318, -0.1536) },
                [3] = { offset = vector3(-0.06000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1118, -0.0336) },
                [4] = { offset = vector3(0.06000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0082, 0.0864) },
                [5] = { offset = vector3(0.18000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1282, 0.2064) },
                [6] = { offset = vector3(0.30000, 0.04295, 0.46621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2482, 0.3264) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.30000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3332, -0.2668) },
                [2] = { offset = vector3(-0.18000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2132, -0.1468) },
                [3] = { offset = vector3(-0.06000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0932, -0.0268) },
                [4] = { offset = vector3(0.06000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0268, 0.0932) },
                [5] = { offset = vector3(0.18000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1468, 0.2132) },
                [6] = { offset = vector3(0.30000, 0.05182, 0.44375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2668, 0.3332) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.29982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3304, -0.2687) },
                [2] = { offset = vector3(-0.17982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2104, -0.1487) },
                [3] = { offset = vector3(-0.05982, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0904, -0.0287) },
                [4] = { offset = vector3(0.06018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0296, 0.0913) },
                [5] = { offset = vector3(0.18018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1496, 0.2113) },
                [6] = { offset = vector3(0.30018, 0.04281, 0.44332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2696, 0.3313) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.30000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3293, -0.2707) },
                [2] = { offset = vector3(-0.18000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2093, -0.1507) },
                [3] = { offset = vector3(-0.06000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0893, -0.0307) },
                [4] = { offset = vector3(0.06000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0307, 0.0893) },
                [5] = { offset = vector3(0.18000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1507, 0.2093) },
                [6] = { offset = vector3(0.30000, 0.04515, 0.46963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2707, 0.3293) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.30371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3357, -0.2717) },
                [2] = { offset = vector3(-0.18371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2157, -0.1517) },
                [3] = { offset = vector3(-0.06371, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0957, -0.0317) },
                [4] = { offset = vector3(0.05629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0243, 0.0883) },
                [5] = { offset = vector3(0.17629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1443, 0.2083) },
                [6] = { offset = vector3(0.29629, 0.07883, 0.46101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2643, 0.3283) },
            },
            -- Compact Rifle | modelo: w_ar_assaultrifle_smg
            ['gunny_compactrifle'] = {
                [11] = { offset = vector3(0.22123, 0.04756, 1.42084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1197, 0.3003), on = 1 },
                [12] = { offset = vector3(0.22123, 0.04756, 0.62084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1197, 0.3003), on = 1 },
                [13] = { offset = vector3(-0.19877, 0.04756, 1.42084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3003, -0.1197), on = 2 },
                [14] = { offset = vector3(-0.19877, 0.04756, 0.62084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3003, -0.1197), on = 2 },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.30000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3557, -0.2707) },
                [2] = { offset = vector3(-0.18000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2357, -0.1507) },
                [3] = { offset = vector3(-0.06000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1157, -0.0307) },
                [4] = { offset = vector3(0.06000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0043, 0.0893) },
                [5] = { offset = vector3(0.18000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1243, 0.2093) },
                [6] = { offset = vector3(0.30000, 0.06272, 0.46572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2443, 0.3293) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.30000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3386, -0.2619) },
                [2] = { offset = vector3(-0.18000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2186, -0.1419) },
                [3] = { offset = vector3(-0.06000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0986, -0.0219) },
                [4] = { offset = vector3(0.06000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0214, 0.0981) },
                [5] = { offset = vector3(0.18000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1414, 0.2181) },
                [6] = { offset = vector3(0.30000, 0.04710, 0.42910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2614, 0.3381) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.30000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3340, -0.2759) },
                [2] = { offset = vector3(-0.18000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2140, -0.1559) },
                [3] = { offset = vector3(-0.06000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0940, -0.0359) },
                [4] = { offset = vector3(0.06000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0260, 0.0841) },
                [5] = { offset = vector3(0.18000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1460, 0.2041) },
                [6] = { offset = vector3(0.30000, 0.07755, 0.41562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2660, 0.3241) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.30488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3444, -0.2380) },
                [2] = { offset = vector3(-0.18488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2244, -0.1180) },
                [3] = { offset = vector3(-0.06488, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1044, 0.0020) },
                [4] = { offset = vector3(0.05512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0156, 0.1220) },
                [5] = { offset = vector3(0.17512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1356, 0.2420) },
                [6] = { offset = vector3(0.29512, 0.09039, 0.42715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2556, 0.3620) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.31123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3791, -0.2590) },
                [2] = { offset = vector3(-0.19123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2591, -0.1390) },
                [3] = { offset = vector3(-0.07123, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1391, -0.0190) },
                [4] = { offset = vector3(0.04877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0191, 0.1010) },
                [5] = { offset = vector3(0.16877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1009, 0.2210) },
                [6] = { offset = vector3(0.28877, 0.07379, 0.42275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2209, 0.3410) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.29170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3596, -0.2468) },
                [2] = { offset = vector3(-0.17170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2396, -0.1268) },
                [3] = { offset = vector3(-0.05170, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1196, -0.0068) },
                [4] = { offset = vector3(0.06830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0004, 0.1132) },
                [5] = { offset = vector3(0.18830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1204, 0.2332) },
                [6] = { offset = vector3(0.30830, 0.07281, 0.40469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2404, 0.3532) },
            },
            -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
            ['gunny_sniperrifle'] = {
                [1] = { offset = vector3(-0.30073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3344, -0.2460) },
                [2] = { offset = vector3(-0.18073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2144, -0.1260) },
                [3] = { offset = vector3(-0.06073, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0944, -0.0060) },
                [4] = { offset = vector3(0.05927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0256, 0.1140) },
                [5] = { offset = vector3(0.17927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1456, 0.2340) },
                [6] = { offset = vector3(0.29927, 0.02464, 0.39590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2656, 0.3540) },
            },
            -- Heavy Sniper | modelo: w_sr_heavysniper
            ['gunny_heavysniper'] = {
                [1] = { offset = vector3(-0.29951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3269, -0.2619) },
                [2] = { offset = vector3(-0.17951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2069, -0.1419) },
                [3] = { offset = vector3(-0.05951, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0869, -0.0219) },
                [4] = { offset = vector3(0.06049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0331, 0.0981) },
                [5] = { offset = vector3(0.18049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1531, 0.2181) },
                [6] = { offset = vector3(0.30049, 0.08990, 0.38613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2731, 0.3381) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.30009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3328, -0.2329) },
                [2] = { offset = vector3(-0.18009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2128, -0.1129) },
                [3] = { offset = vector3(-0.06009, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0928, 0.0071) },
                [4] = { offset = vector3(0.05991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0272, 0.1271) },
                [5] = { offset = vector3(0.17991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1472, 0.2471) },
                [6] = { offset = vector3(0.29991, 0.07429, 0.38230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2672, 0.3671) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.30000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3234, -0.2727) },
                [2] = { offset = vector3(-0.18000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2034, -0.1527) },
                [3] = { offset = vector3(-0.06000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0834, -0.0327) },
                [4] = { offset = vector3(0.06000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0366, 0.0873) },
                [5] = { offset = vector3(0.18000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1566, 0.2073) },
                [6] = { offset = vector3(0.30000, 0.06395, 0.43350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2766, 0.3273) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.29992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3225, -0.2588) },
                [2] = { offset = vector3(-0.17992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2025, -0.1388) },
                [3] = { offset = vector3(-0.05992, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0825, -0.0188) },
                [4] = { offset = vector3(0.06008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0375, 0.1012) },
                [5] = { offset = vector3(0.18008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1575, 0.2212) },
                [6] = { offset = vector3(0.30008, 0.06104, 0.42724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2775, 0.3412) },
            },
            -- Precision Rifle | modelo: w_sr_precisionrifle_reh
            ['gunny_precisionrifle'] = {
                [1] = { offset = vector3(-0.30073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3271, -0.2392) },
                [2] = { offset = vector3(-0.18073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2071, -0.1192) },
                [3] = { offset = vector3(-0.06073, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0871, 0.0008) },
                [4] = { offset = vector3(0.05927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0329, 0.1208) },
                [5] = { offset = vector3(0.17927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1529, 0.2408) },
                [6] = { offset = vector3(0.29927, 0.05467, 0.39687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2729, 0.3608) },
            },
            -- Double Action Revolver | modelo: whip_gunprop_doubleaction
            ['gunny_doubleaction'] = {
                [7] = { offset = vector3(-0.25500, 0.04000, 1.54138), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.3231, -0.1869) },
                [8] = { offset = vector3(-0.08500, 0.04000, 1.54138), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.1531, -0.0169) },
                [9] = { offset = vector3(0.08500, 0.04000, 1.54138), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.0169, 0.1531) },
                [10] = { offset = vector3(0.25500, 0.04000, 1.54138), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.1869, 0.3231) },
            },
            -- Navy Revolver | modelo: whip_gunprop_navyrevolver
            ['gunny_navyrevolver'] = {
                [7] = { offset = vector3(-0.25500, 0.04000, 1.59118), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.3236, -0.1864) },
                [8] = { offset = vector3(-0.08500, 0.04000, 1.59118), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.1536, -0.0164) },
                [9] = { offset = vector3(0.08500, 0.04000, 1.59118), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.0164, 0.1536) },
                [10] = { offset = vector3(0.25500, 0.04000, 1.59118), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.1864, 0.3236) },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.30000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3288, -0.2712) },
                [2] = { offset = vector3(-0.18000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2088, -0.1512) },
                [3] = { offset = vector3(-0.06000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0888, -0.0312) },
                [4] = { offset = vector3(0.06000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0312, 0.0888) },
                [5] = { offset = vector3(0.18000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1512, 0.2088) },
                [6] = { offset = vector3(0.30000, 0.04124, 0.43794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2712, 0.3288) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.30024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3325, -0.2680) },
                [2] = { offset = vector3(-0.18024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2125, -0.1480) },
                [3] = { offset = vector3(-0.06024, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0925, -0.0280) },
                [4] = { offset = vector3(0.05976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0275, 0.0920) },
                [5] = { offset = vector3(0.17976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1475, 0.2120) },
                [6] = { offset = vector3(0.29976, 0.05931, 0.42129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2675, 0.3320) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [1] = { offset = vector3(-0.30000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3254, -0.2746) },
                [2] = { offset = vector3(-0.18000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2054, -0.1546) },
                [3] = { offset = vector3(-0.06000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0854, -0.0346) },
                [4] = { offset = vector3(0.06000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0346, 0.0854) },
                [5] = { offset = vector3(0.18000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1546, 0.2054) },
                [6] = { offset = vector3(0.30000, 0.04295, 0.26272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2746, 0.3254) },
                [11] = { offset = vector3(0.20983, 0.05000, 1.48725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1483, 0.2717), on = 1 },
                [12] = { offset = vector3(0.20983, 0.05000, 0.68725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1483, 0.2717), on = 1 },
                [13] = { offset = vector3(-0.21017, 0.05000, 1.48725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2717, -0.1483), on = 2 },
                [14] = { offset = vector3(-0.21017, 0.05000, 0.68725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.2717, -0.1483), on = 2 },
            },
            -- Flare Gun | modelo: w_pi_flaregun
            ['gunny_flaregun'] = {
                [7] = { offset = vector3(-0.25500, 0.04000, 1.55773), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3243, -0.1857) },
                [8] = { offset = vector3(-0.08500, 0.04000, 1.55773), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1543, -0.0157) },
                [9] = { offset = vector3(0.08500, 0.04000, 1.55773), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0157, 0.1543) },
                [10] = { offset = vector3(0.25500, 0.04000, 1.55773), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1857, 0.3243) },
            },
            -- Stun Gun | modelo: w_pi_stungun
            ['gunny_stungun'] = {
                [7] = { offset = vector3(-0.26599, 0.04000, 1.52160), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3173, -0.1927) },
                [8] = { offset = vector3(-0.09599, 0.04000, 1.52160), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.1473, -0.0227) },
                [9] = { offset = vector3(0.07401, 0.04000, 1.52160), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0227, 0.1473) },
                [10] = { offset = vector3(0.24401, 0.04000, 1.52160), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1927, 0.3173) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.30000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3312, -0.2692) },
                [2] = { offset = vector3(-0.18000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2112, -0.1492) },
                [3] = { offset = vector3(-0.06000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0912, -0.0292) },
                [4] = { offset = vector3(0.06000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0287, 0.0908) },
                [5] = { offset = vector3(0.18000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1487, 0.2108) },
                [6] = { offset = vector3(0.30000, 0.03563, 0.41396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2687, 0.3308) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.30000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3225, -0.2766) },
                [2] = { offset = vector3(-0.18000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2025, -0.1566) },
                [3] = { offset = vector3(-0.06000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0825, -0.0366) },
                [4] = { offset = vector3(0.06000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0375, 0.0834) },
                [5] = { offset = vector3(0.18000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1575, 0.2034) },
                [6] = { offset = vector3(0.30000, 0.03294, 0.37734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2775, 0.3234) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.30000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3786, -0.2214) },
                [2] = { offset = vector3(-0.18000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2586, -0.1014) },
                [3] = { offset = vector3(-0.06000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1386, 0.0186) },
                [4] = { offset = vector3(0.06000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0186, 0.1386) },
                [5] = { offset = vector3(0.18000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1014, 0.2586) },
                [6] = { offset = vector3(0.30000, 0.09227, 0.38320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2214, 0.3786) },
            },
        },
    },
    ['nr_gunsafe'] = {
        label = 'Cofre de armas',
        slotCount = 7,
        group = { 1, 1, 1, 1, 1, 2, 3 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'PS', 'PS' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'pistola', 'pistola' },
        doors = {
            { model = 'nr_gunsafe_door', hinge = vector3(0.3000, -0.2500, 0.0000), open = 105.0 },
        },
        code = true,
        autoClose = true,
        blockedSlots = {
            ['gunny_combatmg'] = { 1 },
            ['gunny_combatmg_mk2'] = { 1 },
            ['gunny_grenadelauncher'] = { 1, 5 },
            ['gunny_heavysniper_mk2'] = { 5 },
            ['gunny_mg'] = { 5 },
        },
        weapons = {
            -- Pistol | modelo: w_pi_pistol
            ['gunny_pistol'] = {
                [6] = { offset = vector3(-0.31001, 0.03176, 1.04382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3662, -0.2338), on = 1 },
                [7] = { offset = vector3(-0.31001, 0.03176, 0.60382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3662, -0.2338), on = 1 },
            },
            -- Pistol Mk II | modelo: w_pi_pistolmk2
            ['gunny_pistol_mk2'] = {
                [6] = { offset = vector3(-0.31146, 0.03341, 1.04401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3670, -0.2330), on = 1 },
                [7] = { offset = vector3(-0.31146, 0.03341, 0.60401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3670, -0.2330), on = 1 },
            },
            -- Combat Pistol | modelo: w_pi_combatpistol
            ['gunny_combatpistol'] = {
                [6] = { offset = vector3(-0.31611, 0.03176, 1.01794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3679, -0.2321), on = 1 },
                [7] = { offset = vector3(-0.31611, 0.03176, 0.57794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3679, -0.2321), on = 1 },
            },
            -- AP Pistol | modelo: w_pi_appistol
            ['gunny_appistol'] = {
                [6] = { offset = vector3(-0.30757, 0.03176, 1.06432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3598, -0.2402), on = 1 },
                [7] = { offset = vector3(-0.30757, 0.03176, 0.62432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3598, -0.2402), on = 1 },
            },
            -- Pistol .50 | modelo: w_pi_pistol50
            ['gunny_pistol50'] = {
                [6] = { offset = vector3(-0.32979, 0.03200, 1.10241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3815, -0.2185), on = 1 },
                [7] = { offset = vector3(-0.32979, 0.03200, 0.66241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3815, -0.2185), on = 1 },
            },
            -- SNS Pistol | modelo: w_pi_sns_pistol
            ['gunny_snspistol'] = {
                [6] = { offset = vector3(-0.31367, 0.03176, 0.97204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3625, -0.2375), on = 1 },
                [7] = { offset = vector3(-0.31367, 0.03176, 0.53204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3625, -0.2375), on = 1 },
            },
            -- SNS Pistol Mk II | modelo: w_pi_sns_pistolmk2
            ['gunny_snspistol_mk2'] = {
                [6] = { offset = vector3(-0.31318, 0.03371, 0.97253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3630, -0.2370), on = 1 },
                [7] = { offset = vector3(-0.31318, 0.03371, 0.53253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3630, -0.2370), on = 1 },
            },
            -- Heavy Pistol | modelo: w_pi_whip_heavypistol
            ['gunny_heavypistol'] = {
                [6] = { offset = vector3(-0.31769, 0.03473, 1.04137), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3707, -0.2293), on = 1 },
                [7] = { offset = vector3(-0.31769, 0.03473, 0.60137), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3707, -0.2293), on = 1 },
            },
            -- Vintage Pistol | modelo: w_pi_vintage_pistol
            ['gunny_vintagepistol'] = {
                [6] = { offset = vector3(-0.31367, 0.03127, 1.06677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3625, -0.2375), on = 1 },
                [7] = { offset = vector3(-0.31367, 0.03127, 0.62677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3625, -0.2375), on = 1 },
            },
            -- Ceramic Pistol | modelo: w_pi_ceramic_pistol
            ['gunny_ceramicpistol'] = {
                [6] = { offset = vector3(-0.31299, 0.03181, 1.00246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3612, -0.2388), on = 1 },
                [7] = { offset = vector3(-0.31299, 0.03181, 0.56246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3612, -0.2388), on = 1 },
            },
            -- Perico Pistol | modelo: w_pi_singleshoth4
            ['gunny_gadgetpistol'] = {
                [6] = { offset = vector3(-0.31392, 0.03224, 1.11315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3593, -0.2407), on = 1 },
                [7] = { offset = vector3(-0.31392, 0.03224, 0.67315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3593, -0.2407), on = 1 },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.18829, 0.00781, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2151, -0.1649) },
                [2] = { offset = vector3(-0.09329, 0.00781, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1201, -0.0699) },
                [3] = { offset = vector3(0.00171, 0.00781, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0251, 0.0251) },
                [4] = { offset = vector3(0.09671, 0.00781, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0699, 0.1201) },
                [5] = { offset = vector3(0.19171, 0.00781, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1649, 0.2151) },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.19016, 0.03612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2144, -0.1667) },
                [2] = { offset = vector3(-0.09516, 0.03612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1194, -0.0717) },
                [3] = { offset = vector3(-0.00016, 0.03612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0244, 0.0233) },
                [4] = { offset = vector3(0.09484, 0.03612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0706, 0.1183) },
                [5] = { offset = vector3(0.18984, 0.03612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1656, 0.2133) },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.18634, 0.01807, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2154, -0.1573) },
                [2] = { offset = vector3(-0.09134, 0.01807, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.1204, -0.0623) },
                [3] = { offset = vector3(0.00366, 0.01807, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.0254, 0.0327) },
                [4] = { offset = vector3(0.09866, 0.01807, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0696, 0.1277) },
                [5] = { offset = vector3(0.19366, 0.01807, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.1646, 0.2227) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.18961, 0.05336, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2178, -0.1519) },
                [2] = { offset = vector3(-0.09461, 0.05336, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1228, -0.0569) },
                [3] = { offset = vector3(0.00039, 0.05336, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0278, 0.0381) },
                [4] = { offset = vector3(0.09539, 0.05336, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0672, 0.1331) },
                [5] = { offset = vector3(0.19039, 0.05336, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1622, 0.2281) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.19000, 0.01514, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2232, -0.1568) },
                [2] = { offset = vector3(-0.09500, 0.01514, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1282, -0.0618) },
                [3] = { offset = vector3(0.00000, 0.01514, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0332, 0.0332) },
                [4] = { offset = vector3(0.09500, 0.01514, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0618, 0.1282) },
                [5] = { offset = vector3(0.19000, 0.01514, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1568, 0.2232) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.19000, 0.02197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2159, -0.1597) },
                [2] = { offset = vector3(-0.09500, 0.02197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1209, -0.0647) },
                [3] = { offset = vector3(0.00000, 0.02197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0259, 0.0303) },
                [4] = { offset = vector3(0.09500, 0.02197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0691, 0.1253) },
                [5] = { offset = vector3(0.19000, 0.02197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1641, 0.2203) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.17511, 0.02832, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2269, -0.1487) },
                [2] = { offset = vector3(-0.08011, 0.02832, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1319, -0.0537) },
                [3] = { offset = vector3(0.01489, 0.02832, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0369, 0.0413) },
                [4] = { offset = vector3(0.10989, 0.02832, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0581, 0.1363) },
                [5] = { offset = vector3(0.20489, 0.02832, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1531, 0.2313) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.18977, 0.03287, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2204, -0.1587) },
                [2] = { offset = vector3(-0.09477, 0.03287, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1254, -0.0637) },
                [3] = { offset = vector3(0.00023, 0.03287, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0304, 0.0313) },
                [4] = { offset = vector3(0.09523, 0.03287, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0646, 0.1263) },
                [5] = { offset = vector3(0.19023, 0.03287, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1596, 0.2213) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.19000, 0.06787, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2193, -0.1607) },
                [2] = { offset = vector3(-0.09500, 0.06787, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1243, -0.0657) },
                [3] = { offset = vector3(0.00000, 0.06787, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0293, 0.0293) },
                [4] = { offset = vector3(0.09500, 0.06787, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0657, 0.1243) },
                [5] = { offset = vector3(0.19000, 0.06787, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1607, 0.2193) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.19917, 0.05179, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2312, -0.1671) },
                [2] = { offset = vector3(-0.10417, 0.05179, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1362, -0.0721) },
                [3] = { offset = vector3(-0.00917, 0.05179, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0412, 0.0229) },
                [4] = { offset = vector3(0.08583, 0.05179, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0538, 0.1179) },
                [5] = { offset = vector3(0.18083, 0.05179, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1488, 0.2129) },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.17633, 0.05298, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2320, -0.1470) },
                [2] = { offset = vector3(-0.08133, 0.05298, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1370, -0.0520) },
                [3] = { offset = vector3(0.01367, 0.05298, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0420, 0.0430) },
                [4] = { offset = vector3(0.10867, 0.05298, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0530, 0.1380) },
                [5] = { offset = vector3(0.20367, 0.05298, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1480, 0.2330) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.18976, 0.02710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2283, -0.1517) },
                [2] = { offset = vector3(-0.09476, 0.02710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1333, -0.0567) },
                [3] = { offset = vector3(0.00024, 0.02710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0383, 0.0383) },
                [4] = { offset = vector3(0.09524, 0.02710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0567, 0.1333) },
                [5] = { offset = vector3(0.19024, 0.02710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1517, 0.2283) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.19000, 0.05755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2240, -0.1659) },
                [2] = { offset = vector3(-0.09500, 0.05755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1290, -0.0709) },
                [3] = { offset = vector3(-0.00000, 0.05755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0340, 0.0241) },
                [4] = { offset = vector3(0.09500, 0.05755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0610, 0.1191) },
                [5] = { offset = vector3(0.19000, 0.05755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1560, 0.2141) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.19488, 0.04468, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2344, -0.1280) },
                [2] = { offset = vector3(-0.09988, 0.04468, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1394, -0.0330) },
                [3] = { offset = vector3(-0.00488, 0.04468, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0444, 0.0620) },
                [4] = { offset = vector3(0.09012, 0.04468, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0506, 0.1570) },
                [5] = { offset = vector3(0.18512, 0.04468, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1456, 0.2520) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.18683, 0.04980, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2547, -0.1346) },
                [2] = { offset = vector3(-0.09183, 0.04980, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1597, -0.0396) },
                [3] = { offset = vector3(0.00317, 0.04980, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0647, 0.0554) },
                [4] = { offset = vector3(0.09817, 0.04980, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0303, 0.1504) },
                [5] = { offset = vector3(0.19317, 0.04980, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1253, 0.2454) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.18170, 0.04956, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2496, -0.1368) },
                [2] = { offset = vector3(-0.08670, 0.04956, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1546, -0.0418) },
                [3] = { offset = vector3(0.00830, 0.04956, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0596, 0.0532) },
                [4] = { offset = vector3(0.10330, 0.04956, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0354, 0.1482) },
                [5] = { offset = vector3(0.19830, 0.04956, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1304, 0.2432) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.19009, 0.05032, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2228, -0.1229) },
                [2] = { offset = vector3(-0.09509, 0.05032, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1278, -0.0279) },
                [3] = { offset = vector3(-0.00009, 0.05032, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0328, 0.0671) },
                [4] = { offset = vector3(0.09491, 0.05032, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0622, 0.1621) },
                [5] = { offset = vector3(0.18991, 0.05032, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1572, 0.2571) },
            },
            -- Marksman Rifle | modelo: w_sr_marksmanrifle
            ['gunny_marksmanrifle'] = {
                [1] = { offset = vector3(-0.19000, 0.04395, 0.42350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2134, -0.1627) },
                [2] = { offset = vector3(-0.09500, 0.04395, 0.42350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1184, -0.0677) },
                [3] = { offset = vector3(0.00000, 0.04395, 0.42350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0234, 0.0273) },
                [4] = { offset = vector3(0.09500, 0.04395, 0.42350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0716, 0.1223) },
                [5] = { offset = vector3(0.19000, 0.04395, 0.42350), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1666, 0.2173) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.18999, 0.07580, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2126, -0.1489) },
                [2] = { offset = vector3(-0.09499, 0.07580, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1176, -0.0539) },
                [3] = { offset = vector3(0.00001, 0.07580, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0226, 0.0411) },
                [4] = { offset = vector3(0.09501, 0.07580, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0724, 0.1361) },
                [5] = { offset = vector3(0.19001, 0.07580, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1674, 0.2311) },
            },
            -- Assault Shotgun | modelo: w_sg_assaultshotgun
            ['gunny_assaultshotgun'] = {
                [1] = { offset = vector3(-0.19098, 0.01978, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2203, -0.1509) },
                [2] = { offset = vector3(-0.09598, 0.01978, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1253, -0.0559) },
                [3] = { offset = vector3(-0.00098, 0.01978, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0303, 0.0391) },
                [4] = { offset = vector3(0.09402, 0.01978, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0647, 0.1341) },
                [5] = { offset = vector3(0.18902, 0.01978, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1597, 0.2291) },
            },
            -- Heavy Shotgun | modelo: w_sg_heavyshotgun
            ['gunny_heavyshotgun'] = {
                [1] = { offset = vector3(-0.19000, 0.05640, 0.42789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2129, -0.1563) },
                [2] = { offset = vector3(-0.09500, 0.05640, 0.42789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1179, -0.0613) },
                [3] = { offset = vector3(0.00000, 0.05640, 0.42789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0229, 0.0337) },
                [4] = { offset = vector3(0.09500, 0.05640, 0.42789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0721, 0.1287) },
                [5] = { offset = vector3(0.19000, 0.05640, 0.42789), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1671, 0.2237) },
            },
            -- Heavy Revolver | modelo: w_pi_whip_revolver
            ['gunny_revolver'] = {
                [6] = { offset = vector3(-0.32466, 0.03200, 1.17370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3872, -0.2128), on = 1 },
                [7] = { offset = vector3(-0.32466, 0.03200, 0.73370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3872, -0.2128), on = 1 },
            },
            -- Heavy Revolver Mk II | modelo: w_pi_whip_revolvermk2
            ['gunny_revolver_mk2'] = {
                [6] = { offset = vector3(-0.32696, 0.03193, 1.17136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3896, -0.2104), on = 1 },
                [7] = { offset = vector3(-0.32696, 0.03193, 0.73136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3896, -0.2104), on = 1 },
            },
            -- Double Action Revolver | modelo: whip_gunprop_doubleaction
            ['gunny_doubleaction'] = {
                [6] = { offset = vector3(-0.30000, 0.03200, 1.09338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.3681, -0.2319), on = 1 },
                [7] = { offset = vector3(-0.30000, 0.03200, 0.65338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(-0.3681, -0.2319), on = 1 },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.19049, 0.02002, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2193, -0.1617) },
                [2] = { offset = vector3(-0.09549, 0.02002, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1243, -0.0667) },
                [3] = { offset = vector3(-0.00049, 0.02002, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0293, 0.0283) },
                [4] = { offset = vector3(0.09451, 0.02002, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0657, 0.1233) },
                [5] = { offset = vector3(0.18951, 0.02002, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1607, 0.2183) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.19000, 0.02954, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2222, -0.1578) },
                [2] = { offset = vector3(-0.09500, 0.02954, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1272, -0.0628) },
                [3] = { offset = vector3(0.00000, 0.02954, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0322, 0.0322) },
                [4] = { offset = vector3(0.09500, 0.02954, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0628, 0.1272) },
                [5] = { offset = vector3(0.19000, 0.02954, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1578, 0.2222) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [1] = { offset = vector3(-0.19000, 0.04834, 0.25272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2154, -0.1646) },
                [2] = { offset = vector3(-0.09500, 0.04834, 0.25272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1204, -0.0696) },
                [3] = { offset = vector3(0.00000, 0.04834, 0.25272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0254, 0.0254) },
                [4] = { offset = vector3(0.09500, 0.04834, 0.25272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0696, 0.1204) },
                [5] = { offset = vector3(0.19000, 0.04834, 0.25272), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1646, 0.2154) },
            },
            -- Flare Gun | modelo: w_pi_flaregun
            ['gunny_flaregun'] = {
                [6] = { offset = vector3(-0.30000, 0.03200, 1.10973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3693, -0.2307), on = 1 },
                [7] = { offset = vector3(-0.30000, 0.03200, 0.66973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3693, -0.2307), on = 1 },
            },
            -- Stun Gun | modelo: w_pi_stungun
            ['gunny_stungun'] = {
                [6] = { offset = vector3(-0.31099, 0.03200, 1.07360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3623, -0.2377), on = 1 },
                [7] = { offset = vector3(-0.31099, 0.03200, 0.63360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3623, -0.2377), on = 1 },
            },
            -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
            ['gunny_bullpupshotgun'] = {
                [1] = { offset = vector3(-0.19244, 0.02466, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2169, -0.1656) },
                [2] = { offset = vector3(-0.09744, 0.02466, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1219, -0.0706) },
                [3] = { offset = vector3(-0.00244, 0.02466, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0269, 0.0244) },
                [4] = { offset = vector3(0.09256, 0.02466, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0681, 0.1194) },
                [5] = { offset = vector3(0.18756, 0.02466, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1631, 0.2144) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.19000, 0.03418, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2213, -0.1592) },
                [2] = { offset = vector3(-0.09500, 0.03418, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1263, -0.0642) },
                [3] = { offset = vector3(0.00000, 0.03418, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0312, 0.0308) },
                [4] = { offset = vector3(0.09500, 0.03418, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0638, 0.1258) },
                [5] = { offset = vector3(0.19000, 0.03418, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1588, 0.2208) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.19000, 0.02856, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2125, -0.1666) },
                [2] = { offset = vector3(-0.09500, 0.02856, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1175, -0.0716) },
                [3] = { offset = vector3(0.00000, 0.02856, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0225, 0.0234) },
                [4] = { offset = vector3(0.09500, 0.02856, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0725, 0.1184) },
                [5] = { offset = vector3(0.19000, 0.02856, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1675, 0.2134) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.19024, 0.03003, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2689, -0.1116) },
                [2] = { offset = vector3(-0.09524, 0.03003, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1739, -0.0166) },
                [3] = { offset = vector3(-0.00024, 0.03003, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0789, 0.0784) },
                [4] = { offset = vector3(0.09476, 0.03003, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0161, 0.1734) },
                [5] = { offset = vector3(0.18976, 0.03003, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1111, 0.2684) },
            },
        },
    },
    ['nr_gunsafe_xl'] = {
        label = 'Cofre grande',
        slotCount = 18,
        group = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 4, 4, 5, 5, 6, 7 },
        kind = { 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'V', 'H', 'H', 'PS', 'PS', 'PS', 'PS', 'PS', 'PS' },
        class = { 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'longa', 'smg', 'smg', 'pistola', 'pistola', 'pistola', 'pistola', 'smg', 'smg' },
        doors = {
            { model = 'nr_gunsafe_xl_door_l', hinge = vector3(-0.5500, -0.3000, 0.0000), open = -105.0 },
            { model = 'nr_gunsafe_xl_door_r', hinge = vector3(0.5500, -0.3000, 0.0000), open = 105.0 },
        },
        code = true,
        autoClose = true,
        weapons = {
            -- Pistol | modelo: w_pi_pistol
            ['gunny_pistol'] = {
                [13] = { offset = vector3(0.14999, 0.03176, 1.17382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0938, 0.2262), on = 1 },
                [14] = { offset = vector3(0.37999, 0.03176, 1.17382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3238, 0.4562), on = 1 },
                [15] = { offset = vector3(0.14999, 0.03176, 0.72382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0938, 0.2262), on = 1 },
                [16] = { offset = vector3(0.37999, 0.03176, 0.72382), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3238, 0.4562), on = 1 },
            },
            -- Pistol Mk II | modelo: w_pi_pistolmk2
            ['gunny_pistol_mk2'] = {
                [13] = { offset = vector3(0.14854, 0.03341, 1.17401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0930, 0.2270), on = 1 },
                [14] = { offset = vector3(0.37854, 0.03341, 1.17401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3230, 0.4570), on = 1 },
                [15] = { offset = vector3(0.14854, 0.03341, 0.72401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0930, 0.2270), on = 1 },
                [16] = { offset = vector3(0.37854, 0.03341, 0.72401), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3230, 0.4570), on = 1 },
            },
            -- Combat Pistol | modelo: w_pi_combatpistol
            ['gunny_combatpistol'] = {
                [13] = { offset = vector3(0.14389, 0.03176, 1.14794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0921, 0.2279), on = 1 },
                [14] = { offset = vector3(0.37389, 0.03176, 1.14794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3221, 0.4579), on = 1 },
                [15] = { offset = vector3(0.14389, 0.03176, 0.69794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0921, 0.2279), on = 1 },
                [16] = { offset = vector3(0.37389, 0.03176, 0.69794), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3221, 0.4579), on = 1 },
            },
            -- AP Pistol | modelo: w_pi_appistol
            ['gunny_appistol'] = {
                [13] = { offset = vector3(0.15243, 0.03176, 1.19432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1002, 0.2198), on = 1 },
                [14] = { offset = vector3(0.38243, 0.03176, 1.19432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3302, 0.4498), on = 1 },
                [15] = { offset = vector3(0.15243, 0.03176, 0.74432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1002, 0.2198), on = 1 },
                [16] = { offset = vector3(0.38243, 0.03176, 0.74432), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3302, 0.4498), on = 1 },
            },
            -- Pistol .50 | modelo: w_pi_pistol50
            ['gunny_pistol50'] = {
                [13] = { offset = vector3(0.13021, 0.03200, 1.23241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0785, 0.2415), on = 1 },
                [14] = { offset = vector3(0.36021, 0.03200, 1.23241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3085, 0.4715), on = 1 },
                [15] = { offset = vector3(0.13021, 0.03200, 0.78241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0785, 0.2415), on = 1 },
                [16] = { offset = vector3(0.36021, 0.03200, 0.78241), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3085, 0.4715), on = 1 },
            },
            -- SNS Pistol | modelo: w_pi_sns_pistol
            ['gunny_snspistol'] = {
                [13] = { offset = vector3(0.14633, 0.03176, 1.10204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0975, 0.2225), on = 1 },
                [14] = { offset = vector3(0.37633, 0.03176, 1.10204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3275, 0.4525), on = 1 },
                [15] = { offset = vector3(0.14633, 0.03176, 0.65204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0975, 0.2225), on = 1 },
                [16] = { offset = vector3(0.37633, 0.03176, 0.65204), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3275, 0.4525), on = 1 },
            },
            -- SNS Pistol Mk II | modelo: w_pi_sns_pistolmk2
            ['gunny_snspistol_mk2'] = {
                [13] = { offset = vector3(0.14682, 0.03371, 1.10253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0970, 0.2230), on = 1 },
                [14] = { offset = vector3(0.37682, 0.03371, 1.10253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3270, 0.4530), on = 1 },
                [15] = { offset = vector3(0.14682, 0.03371, 0.65253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0970, 0.2230), on = 1 },
                [16] = { offset = vector3(0.37682, 0.03371, 0.65253), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3270, 0.4530), on = 1 },
            },
            -- Heavy Pistol | modelo: w_pi_whip_heavypistol
            ['gunny_heavypistol'] = {
                [13] = { offset = vector3(0.14231, 0.03473, 1.17138), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0893, 0.2307), on = 1 },
                [14] = { offset = vector3(0.37231, 0.03473, 1.17138), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3193, 0.4607), on = 1 },
                [15] = { offset = vector3(0.14231, 0.03473, 0.72137), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0893, 0.2307), on = 1 },
                [16] = { offset = vector3(0.37231, 0.03473, 0.72137), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3193, 0.4607), on = 1 },
            },
            -- Vintage Pistol | modelo: w_pi_vintage_pistol
            ['gunny_vintagepistol'] = {
                [13] = { offset = vector3(0.14633, 0.03127, 1.19677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0975, 0.2225), on = 1 },
                [14] = { offset = vector3(0.37633, 0.03127, 1.19677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3275, 0.4525), on = 1 },
                [15] = { offset = vector3(0.14633, 0.03127, 0.74677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0975, 0.2225), on = 1 },
                [16] = { offset = vector3(0.37633, 0.03127, 0.74677), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3275, 0.4525), on = 1 },
            },
            -- Ceramic Pistol | modelo: w_pi_ceramic_pistol
            ['gunny_ceramicpistol'] = {
                [13] = { offset = vector3(0.14701, 0.03181, 1.13246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0988, 0.2212), on = 1 },
                [14] = { offset = vector3(0.37701, 0.03181, 1.13246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3288, 0.4512), on = 1 },
                [15] = { offset = vector3(0.14701, 0.03181, 0.68246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0988, 0.2212), on = 1 },
                [16] = { offset = vector3(0.37701, 0.03181, 0.68246), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3288, 0.4512), on = 1 },
            },
            -- Perico Pistol | modelo: w_pi_singleshoth4
            ['gunny_gadgetpistol'] = {
                [13] = { offset = vector3(0.14608, 0.03224, 1.24315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1007, 0.2193), on = 1 },
                [14] = { offset = vector3(0.37608, 0.03224, 1.24315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3307, 0.4493), on = 1 },
                [15] = { offset = vector3(0.14608, 0.03224, 0.79315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.1007, 0.2193), on = 1 },
                [16] = { offset = vector3(0.37608, 0.03224, 0.79315), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3307, 0.4493), on = 1 },
            },
            -- SMG | modelo: w_sb_smg
            ['gunny_smg'] = {
                [1] = { offset = vector3(-0.42750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4602, -0.4065) },
                [2] = { offset = vector3(-0.33250, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3652, -0.3115) },
                [3] = { offset = vector3(-0.23750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2702, -0.2165) },
                [4] = { offset = vector3(-0.14250, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1752, -0.1215) },
                [5] = { offset = vector3(-0.04750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0802, -0.0265) },
                [6] = { offset = vector3(0.04750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0148, 0.0685) },
                [7] = { offset = vector3(0.14250, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1098, 0.1635) },
                [8] = { offset = vector3(0.23750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2048, 0.2585) },
                [9] = { offset = vector3(0.33250, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2998, 0.3535) },
                [10] = { offset = vector3(0.42750, 0.09272, 0.40445), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3948, 0.4485) },
                [17] = { offset = vector3(-0.28807, 0.05586, 1.38525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3755, -0.1645), on = 2 },
                [18] = { offset = vector3(-0.28807, 0.05586, 0.58525), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3755, -0.1645), on = 2 },
            },
            -- SMG Mk II | modelo: w_sb_smgmk2
            ['gunny_smg_mk2'] = {
                [11] = { offset = vector3(-0.31015, 0.18800, 1.63111), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.5139, 1.7176) },
                [12] = { offset = vector3(0.18985, 0.18800, 1.63111), rot = vector3(0.0000, 6.5000, -0.0000), span = vector2(1.5139, 1.7176) },
                [17] = { offset = vector3(-0.28685, 0.05513, 1.29004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3762, -0.1638), on = 2 },
                [18] = { offset = vector3(-0.28685, 0.05513, 0.49004), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3762, -0.1638), on = 2 },
            },
            -- Micro SMG | modelo: w_sb_microsmg
            ['gunny_microsmg'] = {
                [17] = { offset = vector3(-0.28221, 0.05000, 1.22314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3677, -0.1723), on = 2 },
                [18] = { offset = vector3(-0.28221, 0.05000, 0.42314), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3677, -0.1723), on = 2 },
            },
            -- Mini SMG | modelo: w_sb_minismg
            ['gunny_minismg'] = {
                [11] = { offset = vector3(-0.31748, 0.18702, 1.55021), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4574, 1.6322) },
                [12] = { offset = vector3(0.18252, 0.18702, 1.55021), rot = vector3(0.0000, -0.0000, -0.0000), span = vector2(1.4574, 1.6322) },
                [17] = { offset = vector3(-0.27537, 0.04097, 1.20459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3574, -0.1826), on = 2 },
                [18] = { offset = vector3(-0.27537, 0.04097, 0.40459), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3574, -0.1826), on = 2 },
            },
            -- Assault SMG | modelo: w_sb_assaultsmg
            ['gunny_assaultsmg'] = {
                [1] = { offset = vector3(-0.42579, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4526, -0.4024) },
                [2] = { offset = vector3(-0.33079, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3576, -0.3074) },
                [3] = { offset = vector3(-0.23579, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2626, -0.2124) },
                [4] = { offset = vector3(-0.14079, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1676, -0.1174) },
                [5] = { offset = vector3(-0.04579, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0726, -0.0224) },
                [6] = { offset = vector3(0.04921, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0224, 0.0726) },
                [7] = { offset = vector3(0.14421, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1174, 0.1676) },
                [8] = { offset = vector3(0.23921, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2124, 0.2626) },
                [9] = { offset = vector3(0.33421, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3074, 0.3576) },
                [10] = { offset = vector3(0.42921, 0.06050, 0.44205), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4024, 0.4526) },
                [17] = { offset = vector3(-0.28099, 0.05171, 1.25293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3713, -0.1687), on = 2 },
                [18] = { offset = vector3(-0.28099, 0.05171, 0.45293), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3713, -0.1687), on = 2 },
            },
            -- Combat PDW | modelo: w_sb_pdw
            ['gunny_combatpdw'] = {
                [1] = { offset = vector3(-0.42766, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4519, -0.4042) },
                [2] = { offset = vector3(-0.33266, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3569, -0.3092) },
                [3] = { offset = vector3(-0.23766, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2619, -0.2142) },
                [4] = { offset = vector3(-0.14266, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1669, -0.1192) },
                [5] = { offset = vector3(-0.04766, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0719, -0.0242) },
                [6] = { offset = vector3(0.04734, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0231, 0.0708) },
                [7] = { offset = vector3(0.14234, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1181, 0.1658) },
                [8] = { offset = vector3(0.23734, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2131, 0.2608) },
                [9] = { offset = vector3(0.33234, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3081, 0.3558) },
                [10] = { offset = vector3(0.42734, 0.08612, 0.39632), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4031, 0.4508) },
                [17] = { offset = vector3(-0.29040, 0.05035, 1.36632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3738, -0.1662), on = 2 },
                [18] = { offset = vector3(-0.29040, 0.05035, 0.56632), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3738, -0.1662), on = 2 },
            },
            -- Machine Pistol | modelo: w_sb_compactsmg
            ['gunny_machinepistol'] = {
                [11] = { offset = vector3(-0.25036, 0.18800, 1.62061), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.5414, 1.7003) },
                [12] = { offset = vector3(0.24964, 0.18800, 1.62061), rot = vector3(0.0000, 8.0000, -0.0000), span = vector2(1.5414, 1.7003) },
                [17] = { offset = vector3(-0.27977, 0.05146, 1.19775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3501, -0.1899), on = 2 },
                [18] = { offset = vector3(-0.27977, 0.05146, 0.39775), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3501, -0.1899), on = 2 },
            },
            -- Tactical SMG | modelo: w_pi_pistolsmg_m31
            ['gunny_tecpistol'] = {
                [11] = { offset = vector3(-0.30487, 0.18751, 1.59082), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4742, 1.6670) },
                [12] = { offset = vector3(0.19513, 0.18751, 1.59082), rot = vector3(0.0000, -0.5000, -0.0000), span = vector2(1.4742, 1.6670) },
                [17] = { offset = vector3(-0.28953, 0.06001, 1.19531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3667, -0.1733), on = 2 },
                [18] = { offset = vector3(-0.28953, 0.06001, 0.39531), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3667, -0.1733), on = 2 },
            },
            -- Assault Rifle | modelo: whip_gunprop_assaultrifle
            ['gunny_rifle'] = {
                [1] = { offset = vector3(-0.42359, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.4526, -0.3945) },
                [2] = { offset = vector3(-0.32859, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.3576, -0.2995) },
                [3] = { offset = vector3(-0.23359, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.2626, -0.2045) },
                [4] = { offset = vector3(-0.13859, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.1676, -0.1095) },
                [5] = { offset = vector3(-0.04359, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(-0.0726, -0.0145) },
                [6] = { offset = vector3(0.05141, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.0224, 0.0805) },
                [7] = { offset = vector3(0.14641, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.1174, 0.1755) },
                [8] = { offset = vector3(0.24141, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.2124, 0.2705) },
                [9] = { offset = vector3(0.33641, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.3074, 0.3655) },
                [10] = { offset = vector3(0.43141, 0.11295, 0.53341), rot = vector3(0.0000, -90.0000, -180.0000), span = vector2(0.4024, 0.4605) },
            },
            -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
            ['gunny_rifle_mk2'] = {
                [1] = { offset = vector3(-0.42711, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4553, -0.3894) },
                [2] = { offset = vector3(-0.33211, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3603, -0.2944) },
                [3] = { offset = vector3(-0.23711, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2653, -0.1994) },
                [4] = { offset = vector3(-0.14211, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1703, -0.1044) },
                [5] = { offset = vector3(-0.04711, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0753, -0.0094) },
                [6] = { offset = vector3(0.04789, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0197, 0.0856) },
                [7] = { offset = vector3(0.14289, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1147, 0.1806) },
                [8] = { offset = vector3(0.23789, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2097, 0.2756) },
                [9] = { offset = vector3(0.33289, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3047, 0.3706) },
                [10] = { offset = vector3(0.42789, 0.10725, 0.42995), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3997, 0.4656) },
            },
            -- Carbine Rifle | modelo: w_ar_carbinerifle
            ['gunny_carbinerifle'] = {
                [1] = { offset = vector3(-0.42896, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4622, -0.3958) },
                [2] = { offset = vector3(-0.33396, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3672, -0.3008) },
                [3] = { offset = vector3(-0.23896, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2722, -0.2058) },
                [4] = { offset = vector3(-0.14396, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1772, -0.1108) },
                [5] = { offset = vector3(-0.04896, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0822, -0.0158) },
                [6] = { offset = vector3(0.04604, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0128, 0.0792) },
                [7] = { offset = vector3(0.14104, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1078, 0.1742) },
                [8] = { offset = vector3(0.23604, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2028, 0.2692) },
                [9] = { offset = vector3(0.33104, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2978, 0.3642) },
                [10] = { offset = vector3(0.42604, 0.11109, 0.43131), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3928, 0.4592) },
            },
            -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
            ['gunny_carbinerifle_mk2'] = {
                [1] = { offset = vector3(-0.42774, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4536, -0.3975) },
                [2] = { offset = vector3(-0.33274, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3586, -0.3025) },
                [3] = { offset = vector3(-0.23774, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2636, -0.2075) },
                [4] = { offset = vector3(-0.14274, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1686, -0.1125) },
                [5] = { offset = vector3(-0.04774, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0736, -0.0175) },
                [6] = { offset = vector3(0.04726, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0214, 0.0775) },
                [7] = { offset = vector3(0.14226, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1164, 0.1725) },
                [8] = { offset = vector3(0.23726, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2114, 0.2675) },
                [9] = { offset = vector3(0.33226, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3064, 0.3625) },
                [10] = { offset = vector3(0.42726, 0.07197, 0.37418), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4014, 0.4575) },
            },
            -- Advanced Rifle | modelo: w_ar_advancedrifle
            ['gunny_advancedrifle'] = {
                [1] = { offset = vector3(-0.42750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4793, -0.4011) },
                [2] = { offset = vector3(-0.33250, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3843, -0.3061) },
                [3] = { offset = vector3(-0.23750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2893, -0.2111) },
                [4] = { offset = vector3(-0.14250, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1943, -0.1161) },
                [5] = { offset = vector3(-0.04750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0993, -0.0211) },
                [6] = { offset = vector3(0.04750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0043, 0.0739) },
                [7] = { offset = vector3(0.14250, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0907, 0.1689) },
                [8] = { offset = vector3(0.23750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1857, 0.2639) },
                [9] = { offset = vector3(0.33250, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2807, 0.3589) },
                [10] = { offset = vector3(0.42750, 0.07295, 0.45621), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3757, 0.4539) },
            },
            -- Special Carbine | modelo: w_ar_specialcarbine
            ['gunny_specialcarbine'] = {
                [1] = { offset = vector3(-0.42750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4607, -0.3943) },
                [2] = { offset = vector3(-0.33250, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3657, -0.2993) },
                [3] = { offset = vector3(-0.23750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2707, -0.2043) },
                [4] = { offset = vector3(-0.14250, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1757, -0.1093) },
                [5] = { offset = vector3(-0.04750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0807, -0.0143) },
                [6] = { offset = vector3(0.04750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0143, 0.0807) },
                [7] = { offset = vector3(0.14250, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1093, 0.1757) },
                [8] = { offset = vector3(0.23750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2043, 0.2707) },
                [9] = { offset = vector3(0.33250, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2993, 0.3657) },
                [10] = { offset = vector3(0.42750, 0.09175, 0.43375), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3943, 0.4607) },
            },
            -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
            ['gunny_specialcarbine_mk2'] = {
                [1] = { offset = vector3(-0.42898, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4596, -0.3979) },
                [2] = { offset = vector3(-0.33398, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3646, -0.3029) },
                [3] = { offset = vector3(-0.23898, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2696, -0.2079) },
                [4] = { offset = vector3(-0.14398, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1746, -0.1129) },
                [5] = { offset = vector3(-0.04898, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0796, -0.0179) },
                [6] = { offset = vector3(0.04602, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0154, 0.0771) },
                [7] = { offset = vector3(0.14102, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1104, 0.1721) },
                [8] = { offset = vector3(0.23602, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2054, 0.2671) },
                [9] = { offset = vector3(0.33102, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3004, 0.3621) },
                [10] = { offset = vector3(0.42602, 0.06992, 0.43332), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3954, 0.4571) },
            },
            -- Bullpup Rifle | modelo: w_ar_bullpuprifle
            ['gunny_bullpuprifle'] = {
                [1] = { offset = vector3(-0.42750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4568, -0.3982) },
                [2] = { offset = vector3(-0.33250, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3618, -0.3032) },
                [3] = { offset = vector3(-0.23750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2668, -0.2082) },
                [4] = { offset = vector3(-0.14250, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1718, -0.1132) },
                [5] = { offset = vector3(-0.04750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0768, -0.0182) },
                [6] = { offset = vector3(0.04750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0182, 0.0768) },
                [7] = { offset = vector3(0.14250, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1132, 0.1718) },
                [8] = { offset = vector3(0.23750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2082, 0.2668) },
                [9] = { offset = vector3(0.33250, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3032, 0.3618) },
                [10] = { offset = vector3(0.42750, 0.07612, 0.45963), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3982, 0.4568) },
            },
            -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
            ['gunny_bullpuprifle_mk2'] = {
                [1] = { offset = vector3(-0.42750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4595, -0.3955) },
                [2] = { offset = vector3(-0.33250, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3645, -0.3005) },
                [3] = { offset = vector3(-0.23750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2695, -0.2055) },
                [4] = { offset = vector3(-0.14250, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1745, -0.1105) },
                [5] = { offset = vector3(-0.04750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0795, -0.0155) },
                [6] = { offset = vector3(0.04750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0155, 0.0795) },
                [7] = { offset = vector3(0.14250, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1105, 0.1745) },
                [8] = { offset = vector3(0.23750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2055, 0.2695) },
                [9] = { offset = vector3(0.33250, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3005, 0.3645) },
                [10] = { offset = vector3(0.42750, 0.09529, 0.45101), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3955, 0.4595) },
            },
            -- Compact Rifle | modelo: w_ar_assaultrifle_smg
            ['gunny_compactrifle'] = {
                [11] = { offset = vector3(-0.37959, 0.18312, 1.54899), rot = vector3(0.0000, -3.5000, -0.0000), span = vector2(1.4653, 1.6675) },
                [12] = { offset = vector3(0.12041, 0.18312, 1.54899), rot = vector3(0.0000, -3.5000, -0.0000), span = vector2(1.4653, 1.6675) },
                [17] = { offset = vector3(-0.25877, 0.04756, 1.36084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3603, -0.1797), on = 2 },
                [18] = { offset = vector3(-0.25877, 0.04756, 0.56084), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3603, -0.1797), on = 2 },
            },
            -- Military Rifle | modelo: w_ar_bullpuprifleh4
            ['gunny_militaryrifle'] = {
                [1] = { offset = vector3(-0.42750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4832, -0.3982) },
                [2] = { offset = vector3(-0.33250, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3882, -0.3032) },
                [3] = { offset = vector3(-0.23750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2932, -0.2082) },
                [4] = { offset = vector3(-0.14250, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1982, -0.1132) },
                [5] = { offset = vector3(-0.04750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1032, -0.0182) },
                [6] = { offset = vector3(0.04750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0082, 0.0768) },
                [7] = { offset = vector3(0.14250, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0868, 0.1718) },
                [8] = { offset = vector3(0.23750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1818, 0.2668) },
                [9] = { offset = vector3(0.33250, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2768, 0.3618) },
                [10] = { offset = vector3(0.42750, 0.09517, 0.45572), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3718, 0.4568) },
            },
            -- Heavy Rifle | modelo: w_ar_heavyrifleh
            ['gunny_heavyrifle'] = {
                [1] = { offset = vector3(-0.42750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4661, -0.3894) },
                [2] = { offset = vector3(-0.33250, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3711, -0.2944) },
                [3] = { offset = vector3(-0.23750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2761, -0.1994) },
                [4] = { offset = vector3(-0.14250, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1811, -0.1044) },
                [5] = { offset = vector3(-0.04750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0861, -0.0094) },
                [6] = { offset = vector3(0.04750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0089, 0.0856) },
                [7] = { offset = vector3(0.14250, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1039, 0.1806) },
                [8] = { offset = vector3(0.23750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1989, 0.2756) },
                [9] = { offset = vector3(0.33250, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2939, 0.3706) },
                [10] = { offset = vector3(0.42750, 0.07710, 0.41910), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3889, 0.4656) },
            },
            -- Battle Rifle | modelo: w_sl_battlerifle_m32
            ['gunny_battlerifle'] = {
                [1] = { offset = vector3(-0.42750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4615, -0.4034) },
                [2] = { offset = vector3(-0.33250, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3665, -0.3084) },
                [3] = { offset = vector3(-0.23750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2715, -0.2134) },
                [4] = { offset = vector3(-0.14250, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1765, -0.1184) },
                [5] = { offset = vector3(-0.04750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0815, -0.0234) },
                [6] = { offset = vector3(0.04750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0135, 0.0716) },
                [7] = { offset = vector3(0.14250, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1085, 0.1666) },
                [8] = { offset = vector3(0.23750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2035, 0.2616) },
                [9] = { offset = vector3(0.33250, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2985, 0.3566) },
                [10] = { offset = vector3(0.42750, 0.10755, 0.40562), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3935, 0.4516) },
            },
            -- MG | modelo: w_mg_mg
            ['gunny_mg'] = {
                [1] = { offset = vector3(-0.43238, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4719, -0.3655) },
                [2] = { offset = vector3(-0.33738, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3769, -0.2705) },
                [3] = { offset = vector3(-0.24238, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2819, -0.1755) },
                [4] = { offset = vector3(-0.14738, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1869, -0.0805) },
                [5] = { offset = vector3(-0.05238, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0919, 0.0145) },
                [6] = { offset = vector3(0.04262, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0031, 0.1095) },
                [7] = { offset = vector3(0.13762, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0981, 0.2045) },
                [8] = { offset = vector3(0.23262, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1931, 0.2995) },
                [9] = { offset = vector3(0.32762, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2881, 0.3945) },
                [10] = { offset = vector3(0.42262, 0.14039, 0.41715), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3831, 0.4895) },
            },
            -- Combat MG | modelo: w_mg_combatmg
            ['gunny_combatmg'] = {
                [1] = { offset = vector3(-0.43873, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5066, -0.3865) },
                [2] = { offset = vector3(-0.34373, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4116, -0.2915) },
                [3] = { offset = vector3(-0.24873, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3166, -0.1965) },
                [4] = { offset = vector3(-0.15373, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2216, -0.1015) },
                [5] = { offset = vector3(-0.05873, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1266, -0.0065) },
                [6] = { offset = vector3(0.03627, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0316, 0.0885) },
                [7] = { offset = vector3(0.13127, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0634, 0.1835) },
                [8] = { offset = vector3(0.22627, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1584, 0.2785) },
                [9] = { offset = vector3(0.32127, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2534, 0.3735) },
                [10] = { offset = vector3(0.41627, 0.11201, 0.41275), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3484, 0.4685) },
            },
            -- Combat MG Mk II | modelo: w_mg_combatmgmk2
            ['gunny_combatmg_mk2'] = {
                [1] = { offset = vector3(-0.41920, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4871, -0.3743) },
                [2] = { offset = vector3(-0.32420, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3921, -0.2793) },
                [3] = { offset = vector3(-0.22920, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2971, -0.1843) },
                [4] = { offset = vector3(-0.13420, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2021, -0.0893) },
                [5] = { offset = vector3(-0.03920, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1071, 0.0057) },
                [6] = { offset = vector3(0.05580, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0121, 0.1007) },
                [7] = { offset = vector3(0.15080, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0829, 0.1957) },
                [8] = { offset = vector3(0.24580, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1779, 0.2907) },
                [9] = { offset = vector3(0.34080, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2729, 0.3857) },
                [10] = { offset = vector3(0.43580, 0.10322, 0.39469), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3679, 0.4807) },
            },
            -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
            ['gunny_sniperrifle'] = {
                [1] = { offset = vector3(-0.42823, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4619, -0.3735) },
                [2] = { offset = vector3(-0.33323, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3669, -0.2785) },
                [3] = { offset = vector3(-0.23823, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2719, -0.1835) },
                [4] = { offset = vector3(-0.14323, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1769, -0.0885) },
                [5] = { offset = vector3(-0.04823, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0819, 0.0065) },
                [6] = { offset = vector3(0.04677, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0131, 0.1015) },
                [7] = { offset = vector3(0.14177, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1081, 0.1965) },
                [8] = { offset = vector3(0.23677, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2031, 0.2915) },
                [9] = { offset = vector3(0.33177, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2981, 0.3865) },
                [10] = { offset = vector3(0.42677, 0.05464, 0.38590), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3931, 0.4815) },
            },
            -- Heavy Sniper | modelo: w_sr_heavysniper
            ['gunny_heavysniper'] = {
                [1] = { offset = vector3(-0.42701, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4544, -0.3894) },
                [2] = { offset = vector3(-0.33201, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3594, -0.2944) },
                [3] = { offset = vector3(-0.23701, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2644, -0.1994) },
                [4] = { offset = vector3(-0.14201, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1694, -0.1044) },
                [5] = { offset = vector3(-0.04701, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0744, -0.0094) },
                [6] = { offset = vector3(0.04799, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0206, 0.0856) },
                [7] = { offset = vector3(0.14299, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1156, 0.1806) },
                [8] = { offset = vector3(0.23799, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2106, 0.2756) },
                [9] = { offset = vector3(0.33299, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3056, 0.3706) },
                [10] = { offset = vector3(0.42799, 0.12495, 0.37613), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4006, 0.4656) },
            },
            -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
            ['gunny_heavysniper_mk2'] = {
                [1] = { offset = vector3(-0.42759, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4603, -0.3604) },
                [2] = { offset = vector3(-0.33259, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3653, -0.2654) },
                [3] = { offset = vector3(-0.23759, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2703, -0.1704) },
                [4] = { offset = vector3(-0.14259, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1753, -0.0754) },
                [5] = { offset = vector3(-0.04759, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0803, 0.0196) },
                [6] = { offset = vector3(0.04741, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0147, 0.1146) },
                [7] = { offset = vector3(0.14241, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1097, 0.2096) },
                [8] = { offset = vector3(0.23741, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2047, 0.3046) },
                [9] = { offset = vector3(0.33241, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2997, 0.3996) },
                [10] = { offset = vector3(0.42741, 0.10429, 0.37230), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3947, 0.4946) },
            },
            -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
            ['gunny_marksmanrifle_mk2'] = {
                [1] = { offset = vector3(-0.42742, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4500, -0.3863) },
                [2] = { offset = vector3(-0.33242, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3550, -0.2913) },
                [3] = { offset = vector3(-0.23742, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2600, -0.1963) },
                [4] = { offset = vector3(-0.14242, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1650, -0.1013) },
                [5] = { offset = vector3(-0.04742, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0700, -0.0063) },
                [6] = { offset = vector3(0.04758, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0250, 0.0887) },
                [7] = { offset = vector3(0.14258, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1200, 0.1837) },
                [8] = { offset = vector3(0.23758, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2150, 0.2787) },
                [9] = { offset = vector3(0.33258, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3100, 0.3737) },
                [10] = { offset = vector3(0.42758, 0.09104, 0.41724), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4050, 0.4687) },
            },
            -- Precision Rifle | modelo: w_sr_precisionrifle_reh
            ['gunny_precisionrifle'] = {
                [1] = { offset = vector3(-0.42823, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4546, -0.3667) },
                [2] = { offset = vector3(-0.33323, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3596, -0.2717) },
                [3] = { offset = vector3(-0.23823, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2646, -0.1767) },
                [4] = { offset = vector3(-0.14323, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1696, -0.0817) },
                [5] = { offset = vector3(-0.04823, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0746, 0.0133) },
                [6] = { offset = vector3(0.04677, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0204, 0.1083) },
                [7] = { offset = vector3(0.14177, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1154, 0.2033) },
                [8] = { offset = vector3(0.23677, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2104, 0.2983) },
                [9] = { offset = vector3(0.33177, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3054, 0.3933) },
                [10] = { offset = vector3(0.42677, 0.08467, 0.38687), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4004, 0.4883) },
            },
            -- Assault Shotgun | modelo: w_sg_assaultshotgun
            ['gunny_assaultshotgun'] = {
                [1] = { offset = vector3(-0.42774, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4570, -0.3877) },
                [2] = { offset = vector3(-0.33274, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3620, -0.2927) },
                [3] = { offset = vector3(-0.23774, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2670, -0.1977) },
                [4] = { offset = vector3(-0.14274, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1720, -0.1027) },
                [5] = { offset = vector3(-0.04774, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0770, -0.0077) },
                [6] = { offset = vector3(0.04726, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0180, 0.0873) },
                [7] = { offset = vector3(0.14226, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1130, 0.1823) },
                [8] = { offset = vector3(0.23726, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2080, 0.2773) },
                [9] = { offset = vector3(0.33226, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3030, 0.3723) },
                [10] = { offset = vector3(0.42726, 0.10182, 0.36441), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3980, 0.4673) },
            },
            -- Sweeper Shotgun | modelo: w_sg_sweeper
            ['gunny_autoshotgun'] = {
                [11] = { offset = vector3(-0.28559, 0.17608, 1.59589), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.5113, 1.6875) },
                [12] = { offset = vector3(0.21441, 0.17608, 1.59589), rot = vector3(0.0000, -1.5000, -0.0000), span = vector2(1.5113, 1.6875) },
            },
            -- Heavy Revolver | modelo: w_pi_whip_revolver
            ['gunny_revolver'] = {
                [13] = { offset = vector3(0.13534, 0.03200, 1.30370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0728, 0.2472), on = 1 },
                [14] = { offset = vector3(0.36534, 0.03200, 1.30370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3028, 0.4772), on = 1 },
                [15] = { offset = vector3(0.13534, 0.03200, 0.85370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0728, 0.2472), on = 1 },
                [16] = { offset = vector3(0.36534, 0.03200, 0.85370), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3028, 0.4772), on = 1 },
            },
            -- Heavy Revolver Mk II | modelo: w_pi_whip_revolvermk2
            ['gunny_revolver_mk2'] = {
                [13] = { offset = vector3(0.13304, 0.03193, 1.30136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0704, 0.2496), on = 1 },
                [14] = { offset = vector3(0.36304, 0.03193, 1.30136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3004, 0.4796), on = 1 },
                [15] = { offset = vector3(0.13304, 0.03193, 0.85136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0704, 0.2496), on = 1 },
                [16] = { offset = vector3(0.36304, 0.03193, 0.85136), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3004, 0.4796), on = 1 },
            },
            -- Double Action Revolver | modelo: whip_gunprop_doubleaction
            ['gunny_doubleaction'] = {
                [13] = { offset = vector3(0.16000, 0.03200, 1.22338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.0919, 0.2281), on = 1 },
                [14] = { offset = vector3(0.39000, 0.03200, 1.22338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.3219, 0.4581), on = 1 },
                [15] = { offset = vector3(0.16000, 0.03200, 0.77338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.0919, 0.2281), on = 1 },
                [16] = { offset = vector3(0.39000, 0.03200, 0.77338), rot = vector3(0.0000, 90.0000, 90.0000), span = vector2(0.3219, 0.4581), on = 1 },
            },
            -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
            ['gunny_pumpshotgun'] = {
                [1] = { offset = vector3(-0.42750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4563, -0.3987) },
                [2] = { offset = vector3(-0.33250, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3613, -0.3037) },
                [3] = { offset = vector3(-0.23750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2663, -0.2087) },
                [4] = { offset = vector3(-0.14250, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1713, -0.1137) },
                [5] = { offset = vector3(-0.04750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0763, -0.0187) },
                [6] = { offset = vector3(0.04750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0187, 0.0763) },
                [7] = { offset = vector3(0.14250, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1137, 0.1713) },
                [8] = { offset = vector3(0.23750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2087, 0.2663) },
                [9] = { offset = vector3(0.33250, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3037, 0.3613) },
                [10] = { offset = vector3(0.42750, 0.07124, 0.42794), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3987, 0.4563) },
            },
            -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
            ['gunny_pumpshotgun_mk2'] = {
                [1] = { offset = vector3(-0.42750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4597, -0.3953) },
                [2] = { offset = vector3(-0.33250, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3647, -0.3003) },
                [3] = { offset = vector3(-0.23750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2697, -0.2053) },
                [4] = { offset = vector3(-0.14250, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1747, -0.1103) },
                [5] = { offset = vector3(-0.04750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0797, -0.0153) },
                [6] = { offset = vector3(0.04750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0153, 0.0797) },
                [7] = { offset = vector3(0.14250, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1103, 0.1747) },
                [8] = { offset = vector3(0.23750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2053, 0.2697) },
                [9] = { offset = vector3(0.33250, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3003, 0.3647) },
                [10] = { offset = vector3(0.42750, 0.10054, 0.41129), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3953, 0.4597) },
            },
            -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
            ['gunny_sawnoffshotgun'] = {
                [17] = { offset = vector3(-0.27017, 0.05000, 1.42725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3317, -0.2083), on = 2 },
                [18] = { offset = vector3(-0.27017, 0.05000, 0.62725), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(-0.3317, -0.2083), on = 2 },
            },
            -- Flare Gun | modelo: w_pi_flaregun
            ['gunny_flaregun'] = {
                [13] = { offset = vector3(0.16000, 0.03200, 1.23973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0907, 0.2293), on = 1 },
                [14] = { offset = vector3(0.39000, 0.03200, 1.23973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3207, 0.4593), on = 1 },
                [15] = { offset = vector3(0.16000, 0.03200, 0.78973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0907, 0.2293), on = 1 },
                [16] = { offset = vector3(0.39000, 0.03200, 0.78973), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3207, 0.4593), on = 1 },
            },
            -- Stun Gun | modelo: w_pi_stungun
            ['gunny_stungun'] = {
                [13] = { offset = vector3(0.14901, 0.03200, 1.20360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0977, 0.2223), on = 1 },
                [14] = { offset = vector3(0.37901, 0.03200, 1.20360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3277, 0.4523), on = 1 },
                [15] = { offset = vector3(0.14901, 0.03200, 0.75360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.0977, 0.2223), on = 1 },
                [16] = { offset = vector3(0.37901, 0.03200, 0.75360), rot = vector3(0.0000, 90.0000, -180.0000), span = vector2(0.3277, 0.4523), on = 1 },
            },
            -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
            ['gunny_bullpupshotgun'] = {
                [1] = { offset = vector3(-0.43312, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4575, -0.4063) },
                [2] = { offset = vector3(-0.33812, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3625, -0.3113) },
                [3] = { offset = vector3(-0.24312, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2675, -0.2163) },
                [4] = { offset = vector3(-0.14812, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1725, -0.1213) },
                [5] = { offset = vector3(-0.05312, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0775, -0.0263) },
                [6] = { offset = vector3(0.04188, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0175, 0.0687) },
                [7] = { offset = vector3(0.13688, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1125, 0.1637) },
                [8] = { offset = vector3(0.23188, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2075, 0.2587) },
                [9] = { offset = vector3(0.32688, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3025, 0.3537) },
                [10] = { offset = vector3(0.42188, 0.07637, 0.36002), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3975, 0.4487) },
            },
            -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
            ['gunny_combatshotgun'] = {
                [1] = { offset = vector3(-0.42750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4587, -0.3967) },
                [2] = { offset = vector3(-0.33250, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3638, -0.3017) },
                [3] = { offset = vector3(-0.23750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2687, -0.2067) },
                [4] = { offset = vector3(-0.14250, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1737, -0.1117) },
                [5] = { offset = vector3(-0.04750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0787, -0.0167) },
                [6] = { offset = vector3(0.04750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0162, 0.0783) },
                [7] = { offset = vector3(0.14250, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1113, 0.1733) },
                [8] = { offset = vector3(0.23750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2063, 0.2683) },
                [9] = { offset = vector3(0.33250, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3013, 0.3633) },
                [10] = { offset = vector3(0.42750, 0.06611, 0.40396), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3962, 0.4583) },
            },
            -- Railgun | modelo: w_ar_railgun
            ['gunny_railgun'] = {
                [1] = { offset = vector3(-0.42750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4500, -0.4041) },
                [2] = { offset = vector3(-0.33250, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3550, -0.3091) },
                [3] = { offset = vector3(-0.23750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2600, -0.2141) },
                [4] = { offset = vector3(-0.14250, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1650, -0.1191) },
                [5] = { offset = vector3(-0.04750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0700, -0.0241) },
                [6] = { offset = vector3(0.04750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0250, 0.0709) },
                [7] = { offset = vector3(0.14250, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1200, 0.1659) },
                [8] = { offset = vector3(0.23750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2150, 0.2609) },
                [9] = { offset = vector3(0.33250, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3100, 0.3559) },
                [10] = { offset = vector3(0.42750, 0.06294, 0.36734), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.4050, 0.4509) },
            },
            -- Grenade Launcher | modelo: w_lr_grenadelauncher
            ['gunny_grenadelauncher'] = {
                [1] = { offset = vector3(-0.42750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.5061, -0.3489) },
                [2] = { offset = vector3(-0.33250, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.4111, -0.2539) },
                [3] = { offset = vector3(-0.23750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.3161, -0.1589) },
                [4] = { offset = vector3(-0.14250, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.2211, -0.0639) },
                [5] = { offset = vector3(-0.04750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.1261, 0.0311) },
                [6] = { offset = vector3(0.04750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(-0.0311, 0.1261) },
                [7] = { offset = vector3(0.14250, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.0639, 0.2211) },
                [8] = { offset = vector3(0.23750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.1589, 0.3161) },
                [9] = { offset = vector3(0.33250, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.2539, 0.4111) },
                [10] = { offset = vector3(0.42750, 0.12227, 0.37320), rot = vector3(0.0000, -90.0000, 90.0000), span = vector2(0.3489, 0.5061) },
            },
        },
    },
}
