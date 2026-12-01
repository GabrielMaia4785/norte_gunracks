-- norte_gunracks — configuration (shared)

Config = {}

-- How close (metres) a player must be to a rack to store or take a weapon (checked by the server). The biggest racks
-- are 1.5 m wide: distance is measured from the prop origin, at the bottom centre.
Config.Reach = 2.5

-- Distance (metres) at which stored weapons are drawn on the racks.
Config.DrawDistance = 50.0

-- Key prefix of each rack's whip_core container ('<prefix><rack key>'). Changing it on a server that already has
-- stored weapons leaves those weapons in the old containers.
Config.ContainerPrefix = 'norte_gunracks:'

-- Container name in the /whip container manager, for models without a label of their own.
Config.ContainerName = 'Gun rack'

-- GTA's own gun rack (prop_cs_gunrack) also stores weapons, using the slots in data/prop_cs_gunrack.lua.
-- false: only the 7 props of this resource.
Config.UseGtaRack = true

-- Display name of each slot class (shown while choosing a slot).
Config.ClassNames = {
    long = 'Long guns',
    smg = 'SMG',
    pistol = 'Pistols',
}

-- Doors (lockers and safes): each door is a separate prop, attached to the body at its hinge and rotated on Z.
Config.Doors = {
    AnimMs = 900,              -- how long opening or closing takes
    AutoCloseSeconds = 120,    -- safes: close this long after the last change
}

-- Safe codes (nr_gunsafe and nr_gunsafe_xl). The first player to open a safe chooses its code.
Config.Code = {
    Min = 4,                   -- digits
    Max = 8,
    MaxTries = 5,              -- wrong codes in a row before that player is locked out
    LockoutSeconds = 60,
}

-- Placing racks in the world with /gunrack (staff). They are saved on the server and shown to everyone.
-- Racks also work when they come from a map (.ymap) or another resource: the prop only has to be in the world.
Config.Placement = {
    Enabled = true,
    Ace = 'norte_gunracks.place',  -- add_ace group.admin norte_gunracks.place allow
    SpawnDistance = 80.0,          -- distance (metres) at which placed props are created for each player
    MaxPlaced = 300,
    Reach = 8.0,                   -- how far in front of the camera a prop can be placed (metres)
    TurnStep = 15.0,               -- degrees per mouse wheel click (hold Shift: TurnFine)
    TurnFine = 1.0,
    LiftStep = 0.01,               -- metres per PageUp / PageDown
    RemoveRadius = 3.0,            -- /gunrack remove takes the nearest placed rack within this distance
}

-- The keypad of each safe, in the space of door `door` (its index in doors in data/props.lua): the rectangle of the
-- nr_gr_keypad texture (min/max on x and z, plane at y), where the camera looks at it from, and the size of the digits
-- on the green screen. Measured on the models: only change it if the model changes.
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

-- Where each rack's interaction point sits, in prop space (x sideways, y forward, z up), and the direction it faces
-- (w, degrees). The props face -Y, so the point has a negative y and faces 180. Without a line (prop_cs_gunrack),
-- whip_core places it 0.4 m in front, facing the player.
Config.PromptOffsets = {
    nr_gunrack_wall_a = vector4(-0.033, -0.010, 0.483, 180.0),
    nr_gunrack_wall_b = vector4(-0.010, -0.210, 0.076, 180.0),
    nr_gunrack_floor = vector4(-0.391, -0.256, 0.615, 180.0),
    nr_gunlocker_mesh = vector4(0.006, -0.380, 0.942, 180.0),
    nr_gunlocker_steel = vector4(0.007, -0.250, 0.698, 180.0),
    nr_gunsafe = vector4(-0.148, -0.340, 0.731, 180.0),
    nr_gunsafe_xl = vector4(0.10, -0.46, 0.85, 180.0),
}

-- How much (metres) two neighbouring weapons may overlap along their row (span in data/props.lua). Weapon ends
-- (magazine, sight) sit at different depths, so a little overlap does not show.
Config.SpanTolerance = 0.025
