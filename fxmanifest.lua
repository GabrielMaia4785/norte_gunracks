fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'norte_gunracks'
author 'Norte Roleplay'
description 'Gun racks, lockers and safes for WHIP + whip_gunny: stored weapons stay on display, with their attachments'
version '1.1.0'
repository 'https://github.com/GabrielMaia4785/norte_gunracks'

dependencies {
    'whip_core',
    'whip_gunny',
}
whip_requires '1.0'

-- The models: 7 racks (doors are separate props) and their shared texture dictionary. The .ytyp must be requested
-- for the game to know them.
-- WARNING: restarting this resource unloads the models. Players who can see a rack at that moment may crash.
-- Restart it with players away from the racks, or with the server empty.
data_file 'DLC_ITYP_REQUEST' 'stream/nr_gunracks.ytyp'

shared_scripts {
    '@whip_core/lib/satellite.lua',

    -- whip_gunny's weapons (names, models, components) in GunRacks.Gunny
    'shared/gunny_begin.lua',
    '@whip_gunny/items/calibers.lua',
    '@whip_gunny/items/weapons.lua',
    '@whip_gunny/items/magazines.lua',
    '@whip_gunny/items/attachments.lua',
    'shared/gunny_end.lua',

    'config.lua',
    'data/prop_cs_gunrack.lua',   -- slots of GTA's gun rack
    'data/props.lua',             -- slots of the 7 props (generated)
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
