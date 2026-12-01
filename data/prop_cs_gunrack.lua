-- norte_gunracks — os lugares do prop_cs_gunrack (o armário do GTA), os dois lados
--
-- Offsets locais em metros, medidos no prop_cs_gunrack original: não servem noutro modelo. Rotação em ordem 2
-- (Rz*Rx*Ry), graus. Cada arma tem os 10 lugares, da esquerda para a direita.

GunRacks.GtaRackSlots = {
    prop = 'prop_cs_gunrack',
    slotCount = 10,
    weapons = {
        -- SMG | modelo: w_sb_smg
        ['gunny_smg'] = {
            { weapon = 'gunny_smg', offset = vector3(-0.56750, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_smg', offset = vector3(-0.43933, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_smg', offset = vector3(-0.31116, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_smg', offset = vector3(-0.18298, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_smg', offset = vector3(-0.05481, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_smg', offset = vector3(0.07337, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_smg', offset = vector3(0.20130, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_smg', offset = vector3(0.32971, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_smg', offset = vector3(0.45764, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_smg', offset = vector3(0.58606, 0.00335, 0.04812), rot = vector3(-0.0000, -78.5000, 90.0000) }, -- slot 10
        },
        -- Assault SMG | modelo: w_sb_assaultsmg
        ['gunny_assaultsmg'] = {
            { weapon = 'gunny_assaultsmg', offset = vector3(-0.56750, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_assaultsmg', offset = vector3(-0.43933, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_assaultsmg', offset = vector3(-0.31116, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_assaultsmg', offset = vector3(-0.18298, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_assaultsmg', offset = vector3(-0.05481, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_assaultsmg', offset = vector3(0.07337, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_assaultsmg', offset = vector3(0.20130, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_assaultsmg', offset = vector3(0.32971, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_assaultsmg', offset = vector3(0.45764, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_assaultsmg', offset = vector3(0.58606, -0.00500, 0.08627), rot = vector3(-0.0000, -74.5000, 90.0000) }, -- slot 10
        },
        -- Combat PDW | modelo: w_sb_pdw
        ['gunny_combatpdw'] = {
            { weapon = 'gunny_combatpdw', offset = vector3(-0.56750, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_combatpdw', offset = vector3(-0.43933, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_combatpdw', offset = vector3(-0.31116, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_combatpdw', offset = vector3(-0.18298, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_combatpdw', offset = vector3(-0.05481, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_combatpdw', offset = vector3(0.07337, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_combatpdw', offset = vector3(0.20130, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_combatpdw', offset = vector3(0.32971, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_combatpdw', offset = vector3(0.45764, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_combatpdw', offset = vector3(0.58606, 0.03479, 0.03553), rot = vector3(-0.0000, -85.5000, 90.0000) }, -- slot 10
        },
        -- Assault Rifle | modelo: whip_gunprop_assaultrifle
        ['gunny_rifle'] = {
            { weapon = 'gunny_rifle', offset = vector3(-0.56750, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 1
            { weapon = 'gunny_rifle', offset = vector3(-0.43933, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 2
            { weapon = 'gunny_rifle', offset = vector3(-0.31116, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 3
            { weapon = 'gunny_rifle', offset = vector3(-0.18298, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 4
            { weapon = 'gunny_rifle', offset = vector3(-0.05481, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 5
            { weapon = 'gunny_rifle', offset = vector3(0.07337, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 6
            { weapon = 'gunny_rifle', offset = vector3(0.20130, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 7
            { weapon = 'gunny_rifle', offset = vector3(0.32971, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 8
            { weapon = 'gunny_rifle', offset = vector3(0.45764, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 9
            { weapon = 'gunny_rifle', offset = vector3(0.58606, 0.05650, 0.16250), rot = vector3(165.0000, 90.0000, 0.0000) }, -- slot 10
        },
        -- Assault Rifle Mk II | modelo: w_ar_assaultriflemk2
        ['gunny_rifle_mk2'] = {
            { weapon = 'gunny_rifle_mk2', offset = vector3(-0.56750, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_rifle_mk2', offset = vector3(-0.43933, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_rifle_mk2', offset = vector3(-0.31116, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_rifle_mk2', offset = vector3(-0.18298, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_rifle_mk2', offset = vector3(-0.05481, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_rifle_mk2', offset = vector3(0.07337, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_rifle_mk2', offset = vector3(0.20130, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_rifle_mk2', offset = vector3(0.32971, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_rifle_mk2', offset = vector3(0.45764, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_rifle_mk2', offset = vector3(0.58606, 0.01900, 0.06764), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 10
        },
        -- Carbine Rifle | modelo: w_ar_carbinerifle
        ['gunny_carbinerifle'] = {
            { weapon = 'gunny_carbinerifle', offset = vector3(-0.56750, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_carbinerifle', offset = vector3(-0.43933, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_carbinerifle', offset = vector3(-0.31116, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_carbinerifle', offset = vector3(-0.18298, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_carbinerifle', offset = vector3(-0.05481, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_carbinerifle', offset = vector3(0.07337, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_carbinerifle', offset = vector3(0.20130, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_carbinerifle', offset = vector3(0.32971, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_carbinerifle', offset = vector3(0.45764, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_carbinerifle', offset = vector3(0.58606, -0.01478, 0.08071), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 10
        },
        -- Carbine Rifle Mk II | modelo: w_ar_carbineriflemk2
        ['gunny_carbinerifle_mk2'] = {
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(-0.56750, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(-0.43933, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(-0.31116, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(-0.18298, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(-0.05481, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(0.07337, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(0.20130, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(0.32971, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(0.45764, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_carbinerifle_mk2', offset = vector3(0.58606, -0.02396, 0.02057), rot = vector3(-0.0000, -75.5000, 90.0000) }, -- slot 10
        },
        -- Advanced Rifle | modelo: w_ar_advancedrifle
        ['gunny_advancedrifle'] = {
            { weapon = 'gunny_advancedrifle', offset = vector3(-0.56750, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_advancedrifle', offset = vector3(-0.43933, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_advancedrifle', offset = vector3(-0.31116, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_advancedrifle', offset = vector3(-0.18298, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_advancedrifle', offset = vector3(-0.05481, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_advancedrifle', offset = vector3(0.07337, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_advancedrifle', offset = vector3(0.20130, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_advancedrifle', offset = vector3(0.32971, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_advancedrifle', offset = vector3(0.45764, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_advancedrifle', offset = vector3(0.58606, 0.01055, 0.10021), rot = vector3(-0.0000, -79.2500, 90.0000) }, -- slot 10
        },
        -- Special Carbine | modelo: w_ar_specialcarbine
        ['gunny_specialcarbine'] = {
            { weapon = 'gunny_specialcarbine', offset = vector3(-0.56750, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_specialcarbine', offset = vector3(-0.43933, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_specialcarbine', offset = vector3(-0.31116, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_specialcarbine', offset = vector3(-0.18298, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_specialcarbine', offset = vector3(-0.05481, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_specialcarbine', offset = vector3(0.07337, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_specialcarbine', offset = vector3(0.20130, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_specialcarbine', offset = vector3(0.32971, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_specialcarbine', offset = vector3(0.45764, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_specialcarbine', offset = vector3(0.58606, -0.02477, 0.08825), rot = vector3(-0.0000, -74.0000, 90.0000) }, -- slot 10
        },
        -- Special Carbine Mk II | modelo: w_ar_specialcarbinemk2
        ['gunny_specialcarbine_mk2'] = {
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(-0.56750, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(-0.43933, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(-0.31116, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(-0.18298, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(-0.05481, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(0.07337, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(0.20130, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(0.32971, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(0.45764, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_specialcarbine_mk2', offset = vector3(0.58606, -0.01020, 0.08068), rot = vector3(-0.0000, -79.0000, 90.0000) }, -- slot 10
        },
        -- Bullpup Rifle | modelo: w_ar_bullpuprifle
        ['gunny_bullpuprifle'] = {
            { weapon = 'gunny_bullpuprifle', offset = vector3(-0.56750, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_bullpuprifle', offset = vector3(-0.43933, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_bullpuprifle', offset = vector3(-0.31116, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_bullpuprifle', offset = vector3(-0.18298, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_bullpuprifle', offset = vector3(-0.05481, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_bullpuprifle', offset = vector3(0.07337, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_bullpuprifle', offset = vector3(0.20130, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_bullpuprifle', offset = vector3(0.32971, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_bullpuprifle', offset = vector3(0.45764, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_bullpuprifle', offset = vector3(0.58606, -0.00377, 0.10565), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 10
        },
        -- Bullpup Rifle Mk II | modelo: w_ar_bullpupriflemk2
        ['gunny_bullpuprifle_mk2'] = {
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(-0.56750, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(-0.43933, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(-0.31116, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(-0.18298, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(-0.05481, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(0.07337, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(0.20130, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(0.32971, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(0.45764, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_bullpuprifle_mk2', offset = vector3(0.58606, 0.00218, 0.09855), rot = vector3(-0.0000, -77.5000, 90.0000) }, -- slot 10
        },
        -- Military Rifle | modelo: w_ar_bullpuprifleh4
        ['gunny_militaryrifle'] = {
            { weapon = 'gunny_militaryrifle', offset = vector3(-0.56750, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_militaryrifle', offset = vector3(-0.43933, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_militaryrifle', offset = vector3(-0.31116, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_militaryrifle', offset = vector3(-0.18298, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_militaryrifle', offset = vector3(-0.05481, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_militaryrifle', offset = vector3(0.07337, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_militaryrifle', offset = vector3(0.20130, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_militaryrifle', offset = vector3(0.32971, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_militaryrifle', offset = vector3(0.45764, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_militaryrifle', offset = vector3(0.58606, -0.01469, 0.09830), rot = vector3(-0.0000, -72.0000, 90.0000) }, -- slot 10
        },
        -- Heavy Rifle | modelo: w_ar_heavyrifleh
        ['gunny_heavyrifle'] = {
            { weapon = 'gunny_heavyrifle', offset = vector3(-0.56750, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_heavyrifle', offset = vector3(-0.43933, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_heavyrifle', offset = vector3(-0.31116, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_heavyrifle', offset = vector3(-0.18298, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_heavyrifle', offset = vector3(-0.05481, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_heavyrifle', offset = vector3(0.07337, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_heavyrifle', offset = vector3(0.20130, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_heavyrifle', offset = vector3(0.32971, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_heavyrifle', offset = vector3(0.45764, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_heavyrifle', offset = vector3(0.58606, -0.01638, 0.07167), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 10
        },
        -- Service Carbine | modelo: w_ar_carbinerifle_reh
        ['gunny_tacticalrifle'] = {
            { weapon = 'gunny_tacticalrifle', offset = vector3(-0.56750, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_tacticalrifle', offset = vector3(-0.43933, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_tacticalrifle', offset = vector3(-0.31116, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_tacticalrifle', offset = vector3(-0.18298, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_tacticalrifle', offset = vector3(-0.05481, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_tacticalrifle', offset = vector3(0.07337, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_tacticalrifle', offset = vector3(0.20130, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_tacticalrifle', offset = vector3(0.32971, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_tacticalrifle', offset = vector3(0.45764, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_tacticalrifle', offset = vector3(0.58606, -0.01135, 0.08013), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 10
        },
        -- Battle Rifle | modelo: w_sl_battlerifle_m32
        ['gunny_battlerifle'] = {
            { weapon = 'gunny_battlerifle', offset = vector3(-0.56750, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_battlerifle', offset = vector3(-0.43933, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_battlerifle', offset = vector3(-0.31116, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_battlerifle', offset = vector3(-0.18298, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_battlerifle', offset = vector3(-0.05481, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_battlerifle', offset = vector3(0.07337, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_battlerifle', offset = vector3(0.20130, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_battlerifle', offset = vector3(0.32971, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_battlerifle', offset = vector3(0.45764, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_battlerifle', offset = vector3(0.58606, 0.00063, 0.05603), rot = vector3(-0.0000, -74.2500, 90.0000) }, -- slot 10
        },
        -- MG | modelo: w_mg_mg
        ['gunny_mg'] = {
            { weapon = 'gunny_mg', offset = vector3(-0.56750, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_mg', offset = vector3(-0.43933, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_mg', offset = vector3(-0.31116, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_mg', offset = vector3(-0.18298, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_mg', offset = vector3(-0.05481, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_mg', offset = vector3(0.07337, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_mg', offset = vector3(0.20130, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_mg', offset = vector3(0.32971, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_mg', offset = vector3(0.45764, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_mg', offset = vector3(0.58606, -0.00458, 0.06374), rot = vector3(-0.0000, -77.0000, 90.0000) }, -- slot 10
        },
        -- Combat MG | modelo: w_mg_combatmg
        ['gunny_combatmg'] = {
            { weapon = 'gunny_combatmg', offset = vector3(-0.56750, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_combatmg', offset = vector3(-0.43933, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_combatmg', offset = vector3(-0.31116, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_combatmg', offset = vector3(-0.18298, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_combatmg', offset = vector3(-0.05481, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_combatmg', offset = vector3(0.07337, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_combatmg', offset = vector3(0.20130, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_combatmg', offset = vector3(0.32971, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_combatmg', offset = vector3(0.45764, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_combatmg', offset = vector3(0.58606, -0.00694, 0.04792), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 10
        },
        -- Combat MG Mk II | modelo: w_mg_combatmgmk2
        ['gunny_combatmg_mk2'] = {
            { weapon = 'gunny_combatmg_mk2', offset = vector3(-0.56750, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_combatmg_mk2', offset = vector3(-0.43933, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_combatmg_mk2', offset = vector3(-0.31116, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_combatmg_mk2', offset = vector3(-0.18298, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_combatmg_mk2', offset = vector3(-0.05481, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_combatmg_mk2', offset = vector3(0.07337, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_combatmg_mk2', offset = vector3(0.20130, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_combatmg_mk2', offset = vector3(0.32971, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_combatmg_mk2', offset = vector3(0.45764, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_combatmg_mk2', offset = vector3(0.58606, 0.01220, 0.03360), rot = vector3(-0.0000, -80.0000, 90.0000) }, -- slot 10
        },
        -- Gusenberg Sweeper | modelo: w_sb_gusenberg
        ['gunny_gusenberg'] = {
            { weapon = 'gunny_gusenberg', offset = vector3(-0.56750, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_gusenberg', offset = vector3(-0.43933, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_gusenberg', offset = vector3(-0.31116, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_gusenberg', offset = vector3(-0.18298, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_gusenberg', offset = vector3(-0.05481, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_gusenberg', offset = vector3(0.07337, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_gusenberg', offset = vector3(0.20130, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_gusenberg', offset = vector3(0.32971, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_gusenberg', offset = vector3(0.45764, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_gusenberg', offset = vector3(0.58606, -0.03198, 0.06697), rot = vector3(-0.0000, -69.0000, 90.0000) }, -- slot 10
        },
        -- Sniper Rifle | modelo: w_sr_whip_sniperrifle
        ['gunny_sniperrifle'] = {
            { weapon = 'gunny_sniperrifle', offset = vector3(-0.56750, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_sniperrifle', offset = vector3(-0.43933, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_sniperrifle', offset = vector3(-0.31116, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_sniperrifle', offset = vector3(-0.18298, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_sniperrifle', offset = vector3(-0.05481, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_sniperrifle', offset = vector3(0.07337, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_sniperrifle', offset = vector3(0.20130, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_sniperrifle', offset = vector3(0.32971, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_sniperrifle', offset = vector3(0.45764, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_sniperrifle', offset = vector3(0.58606, -0.02483, 0.03956), rot = vector3(-0.0000, -75.2500, 90.0000) }, -- slot 10
        },
        -- Heavy Sniper | modelo: w_sr_heavysniper
        ['gunny_heavysniper'] = {
            { weapon = 'gunny_heavysniper', offset = vector3(-0.56750, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_heavysniper', offset = vector3(-0.43933, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_heavysniper', offset = vector3(-0.31116, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_heavysniper', offset = vector3(-0.18298, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_heavysniper', offset = vector3(-0.05481, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_heavysniper', offset = vector3(0.07337, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_heavysniper', offset = vector3(0.20130, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_heavysniper', offset = vector3(0.32971, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_heavysniper', offset = vector3(0.45764, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_heavysniper', offset = vector3(0.58606, -0.00128, 0.01982), rot = vector3(-0.0000, -76.5000, 90.0000) }, -- slot 10
        },
        -- Heavy Sniper Mk II | modelo: w_sr_heavysnipermk2
        ['gunny_heavysniper_mk2'] = {
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(-0.56750, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 1
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(-0.43933, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 2
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(-0.31116, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 3
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(-0.18298, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 4
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(-0.05481, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 5
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(0.07337, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 6
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(0.20130, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 7
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(0.32971, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 8
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(0.45764, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 9
            { weapon = 'gunny_heavysniper_mk2', offset = vector3(0.58606, -0.01523, 0.02455), rot = vector3(-0.0000, -73.5000, 90.0000) }, -- slot 10
        },
        -- Marksman Rifle | modelo: w_sr_marksmanrifle
        ['gunny_marksmanrifle'] = {
            { weapon = 'gunny_marksmanrifle', offset = vector3(-0.56750, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_marksmanrifle', offset = vector3(-0.43933, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_marksmanrifle', offset = vector3(-0.31116, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_marksmanrifle', offset = vector3(-0.18298, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_marksmanrifle', offset = vector3(-0.05481, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_marksmanrifle', offset = vector3(0.07337, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_marksmanrifle', offset = vector3(0.20130, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_marksmanrifle', offset = vector3(0.32971, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_marksmanrifle', offset = vector3(0.45764, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_marksmanrifle', offset = vector3(0.58606, 0.00331, 0.07029), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 10
        },
        -- Marksman Rifle Mk II | modelo: w_sr_marksmanriflemk2
        ['gunny_marksmanrifle_mk2'] = {
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(-0.56750, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(-0.43933, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(-0.31116, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(-0.18298, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(-0.05481, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(0.07337, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(0.20130, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(0.32971, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(0.45764, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_marksmanrifle_mk2', offset = vector3(0.58606, -0.00110, 0.06474), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 10
        },
        -- Precision Rifle | modelo: w_sr_precisionrifle_reh
        ['gunny_precisionrifle'] = {
            { weapon = 'gunny_precisionrifle', offset = vector3(-0.56750, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_precisionrifle', offset = vector3(-0.43933, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_precisionrifle', offset = vector3(-0.31116, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_precisionrifle', offset = vector3(-0.18298, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_precisionrifle', offset = vector3(-0.05481, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_precisionrifle', offset = vector3(0.07337, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_precisionrifle', offset = vector3(0.20130, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_precisionrifle', offset = vector3(0.32971, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_precisionrifle', offset = vector3(0.45764, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_precisionrifle', offset = vector3(0.58606, -0.01403, 0.03481), rot = vector3(-0.0000, -77.7500, 90.0000) }, -- slot 10
        },
        -- Assault Shotgun | modelo: w_sg_assaultshotgun
        ['gunny_assaultshotgun'] = {
            { weapon = 'gunny_assaultshotgun', offset = vector3(-0.56750, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_assaultshotgun', offset = vector3(-0.43933, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_assaultshotgun', offset = vector3(-0.31116, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_assaultshotgun', offset = vector3(-0.18298, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_assaultshotgun', offset = vector3(-0.05481, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_assaultshotgun', offset = vector3(0.07337, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_assaultshotgun', offset = vector3(0.20130, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_assaultshotgun', offset = vector3(0.32971, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_assaultshotgun', offset = vector3(0.45764, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_assaultshotgun', offset = vector3(0.58606, -0.01018, 0.00364), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 10
        },
        -- Heavy Shotgun | modelo: w_sg_heavyshotgun
        ['gunny_heavyshotgun'] = {
            { weapon = 'gunny_heavyshotgun', offset = vector3(-0.56750, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 1
            { weapon = 'gunny_heavyshotgun', offset = vector3(-0.43933, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 2
            { weapon = 'gunny_heavyshotgun', offset = vector3(-0.31116, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 3
            { weapon = 'gunny_heavyshotgun', offset = vector3(-0.18298, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 4
            { weapon = 'gunny_heavyshotgun', offset = vector3(-0.05481, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 5
            { weapon = 'gunny_heavyshotgun', offset = vector3(0.07337, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 6
            { weapon = 'gunny_heavyshotgun', offset = vector3(0.20130, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 7
            { weapon = 'gunny_heavyshotgun', offset = vector3(0.32971, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 8
            { weapon = 'gunny_heavyshotgun', offset = vector3(0.45764, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 9
            { weapon = 'gunny_heavyshotgun', offset = vector3(0.58606, 0.01403, 0.06747), rot = vector3(-0.0000, -76.0000, 90.0000) }, -- slot 10
        },
        -- Pump Shotgun | modelo: w_sg_whip_pumpshotgun
        ['gunny_pumpshotgun'] = {
            { weapon = 'gunny_pumpshotgun', offset = vector3(-0.56750, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_pumpshotgun', offset = vector3(-0.43933, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_pumpshotgun', offset = vector3(-0.31116, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_pumpshotgun', offset = vector3(-0.18298, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_pumpshotgun', offset = vector3(-0.05481, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_pumpshotgun', offset = vector3(0.07337, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_pumpshotgun', offset = vector3(0.20130, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_pumpshotgun', offset = vector3(0.32971, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_pumpshotgun', offset = vector3(0.45764, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_pumpshotgun', offset = vector3(0.58606, -0.02115, 0.08923), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 10
        },
        -- Pump Shotgun Mk II | modelo: w_sg_pumpshotgunmk2
        ['gunny_pumpshotgun_mk2'] = {
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(-0.56750, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(-0.43933, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(-0.31116, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(-0.18298, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(-0.05481, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(0.07337, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(0.20130, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(0.32971, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(0.45764, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_pumpshotgun_mk2', offset = vector3(0.58606, -0.03386, 0.05891), rot = vector3(-0.0000, -73.7500, 90.0000) }, -- slot 10
        },
        -- Sawed-Off Shotgun | modelo: w_sg_whip_sawnoff
        ['gunny_sawnoffshotgun'] = {
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(-0.56750, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(-0.43933, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(-0.31116, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(-0.18298, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(-0.05481, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(0.07337, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(0.20130, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(0.32971, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(0.45764, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_sawnoffshotgun', offset = vector3(0.58606, -0.02951, -0.10039), rot = vector3(-0.0000, -78.7500, 90.0000) }, -- slot 10
        },
        -- Musket | modelo: w_ar_musket
        ['gunny_musket'] = {
            { weapon = 'gunny_musket', offset = vector3(-0.56750, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_musket', offset = vector3(-0.43933, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_musket', offset = vector3(-0.31116, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_musket', offset = vector3(-0.18298, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_musket', offset = vector3(-0.05481, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_musket', offset = vector3(0.07337, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_musket', offset = vector3(0.20130, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_musket', offset = vector3(0.32971, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_musket', offset = vector3(0.45764, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_musket', offset = vector3(0.58606, -0.04061, 0.03505), rot = vector3(-0.0000, -71.2500, 90.0000) }, -- slot 10
        },
        -- Bullpup Shotgun | modelo: w_sg_bullpupshotgun
        ['gunny_bullpupshotgun'] = {
            { weapon = 'gunny_bullpupshotgun', offset = vector3(-0.56750, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_bullpupshotgun', offset = vector3(-0.43933, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_bullpupshotgun', offset = vector3(-0.31116, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_bullpupshotgun', offset = vector3(-0.18298, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_bullpupshotgun', offset = vector3(-0.05481, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_bullpupshotgun', offset = vector3(0.07337, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_bullpupshotgun', offset = vector3(0.20130, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_bullpupshotgun', offset = vector3(0.32971, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_bullpupshotgun', offset = vector3(0.45764, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_bullpupshotgun', offset = vector3(0.58606, 0.01049, 0.00478), rot = vector3(-0.0000, -85.2500, 90.0000) }, -- slot 10
        },
        -- Combat Shotgun | modelo: w_sg_pumpshotgunh4
        ['gunny_combatshotgun'] = {
            { weapon = 'gunny_combatshotgun', offset = vector3(-0.56750, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_combatshotgun', offset = vector3(-0.43933, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_combatshotgun', offset = vector3(-0.31116, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_combatshotgun', offset = vector3(-0.18298, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_combatshotgun', offset = vector3(-0.05481, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_combatshotgun', offset = vector3(0.07337, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_combatshotgun', offset = vector3(0.20130, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_combatshotgun', offset = vector3(0.32971, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_combatshotgun', offset = vector3(0.45764, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_combatshotgun', offset = vector3(0.58606, -0.03262, 0.06459), rot = vector3(-0.0000, -74.7500, 90.0000) }, -- slot 10
        },
        -- Railgun | modelo: w_ar_railgun
        ['gunny_railgun'] = {
            { weapon = 'gunny_railgun', offset = vector3(-0.56750, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 1
            { weapon = 'gunny_railgun', offset = vector3(-0.43933, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 2
            { weapon = 'gunny_railgun', offset = vector3(-0.31116, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 3
            { weapon = 'gunny_railgun', offset = vector3(-0.18298, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 4
            { weapon = 'gunny_railgun', offset = vector3(-0.05481, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 5
            { weapon = 'gunny_railgun', offset = vector3(0.07337, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 6
            { weapon = 'gunny_railgun', offset = vector3(0.20130, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 7
            { weapon = 'gunny_railgun', offset = vector3(0.32971, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 8
            { weapon = 'gunny_railgun', offset = vector3(0.45764, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 9
            { weapon = 'gunny_railgun', offset = vector3(0.58606, -0.02498, 0.01371), rot = vector3(-0.0000, -82.2500, 90.0000) }, -- slot 10
        },
        -- Grenade Launcher | modelo: w_lr_grenadelauncher
        ['gunny_grenadelauncher'] = {
            { weapon = 'gunny_grenadelauncher', offset = vector3(-0.56750, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 1
            { weapon = 'gunny_grenadelauncher', offset = vector3(-0.43933, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 2
            { weapon = 'gunny_grenadelauncher', offset = vector3(-0.31116, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 3
            { weapon = 'gunny_grenadelauncher', offset = vector3(-0.18298, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 4
            { weapon = 'gunny_grenadelauncher', offset = vector3(-0.05481, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 5
            { weapon = 'gunny_grenadelauncher', offset = vector3(0.07337, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 6
            { weapon = 'gunny_grenadelauncher', offset = vector3(0.20130, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 7
            { weapon = 'gunny_grenadelauncher', offset = vector3(0.32971, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 8
            { weapon = 'gunny_grenadelauncher', offset = vector3(0.45764, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 9
            { weapon = 'gunny_grenadelauncher', offset = vector3(0.58606, -0.01316, 0.00433), rot = vector3(-0.0000, -75.7500, 90.0000) }, -- slot 10
        },
    },
    -- Intervalo minimo conservador entre slots ocupados pela mesma arma larga.
    minimumSlotStep = {
        ['gunny_combatmg'] = 2,
        ['gunny_grenadelauncher'] = 2,
    },
    -- Slots junto das laterais onde o envelope do modelo pode atingir a madeira.
    blockedEdgeSlots = {
        ['gunny_mg'] = { 10 },
        ['gunny_heavysniper_mk2'] = { 10 },
        ['gunny_grenadelauncher'] = { 10 },
    },
}
