fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'norte_gunracks'
author 'Norte Roleplay'
description 'Armários, racks e cofres de armas para WHIP + whip_gunny: as armas guardadas ficam à vista, com acessórios'
version '1.0.0'
repository 'https://github.com/GabrielMaia4785/norte_gunracks'

dependencies {
    'whip_core',
    'whip_gunny',
}
whip_requires '1.0'

-- Os modelos: 7 armários (com as portas à parte) e a textura comum. O .ytyp tem de ser pedido para o jogo os conhecer.
-- ATENÇÃO: reiniciar este recurso descarrega os modelos. Com armários à vista de jogadores, o jogo deles pode
-- rebentar. Reinicia-o com os jogadores longe dos armários, ou com o servidor vazio.
data_file 'DLC_ITYP_REQUEST' 'stream/nr_gunracks.ytyp'

shared_scripts {
    '@whip_core/lib/satellite.lua',

    -- As armas do whip_gunny (nomes, modelos, peças) em GunRacks.Gunny
    'shared/gunny_begin.lua',
    '@whip_gunny/items/calibers.lua',
    '@whip_gunny/items/weapons.lua',
    '@whip_gunny/items/magazines.lua',
    '@whip_gunny/items/attachments.lua',
    'shared/gunny_end.lua',

    'config.lua',
    'data/prop_cs_gunrack.lua',   -- os lugares do armário do GTA
    'data/props.lua',             -- os lugares dos 7 props (gerado)
    'shared/looks.lua',
    'shared/racks.lua',
}

server_scripts {
    'server/racks.lua',
    'server/placement.lua',
}

client_scripts {
    'client/weapon_objects.lua',
    'client/keypad.lua',
    'client/racks.lua',
    'client/placement.lua',
}
