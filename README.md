# norte_gunracks

Gun racks, lockers and safes for FiveM servers running **[WHIP](https://github.com/WHIPFX)** and **[whip_gunny](https://github.com/WHIPFX/whip_gunny)**. Stored weapons stay **on display on the prop**, with the attachments, magazine and tint they were stored with.

Made by the **Norte Roleplay** team and shared with the community.

| | | |
|:-:|:-:|:-:|
| ![Wall rack (hooks)](docs/img/nr_gunrack_wall_a.png) | ![Wall rack (panel)](docs/img/nr_gunrack_wall_b.png) | ![Floor gun rack](docs/img/nr_gunrack_floor.png) |
| `nr_gunrack_wall_a` | `nr_gunrack_wall_b` | `nr_gunrack_floor` |
| ![Gun locker (mesh)](docs/img/nr_gunlocker_mesh.png) | ![Gun locker (steel)](docs/img/nr_gunlocker_steel.png) | ![Gun safe](docs/img/nr_gunsafe.png) |
| `nr_gunlocker_mesh` | `nr_gunlocker_steel` | `nr_gunsafe` |
| ![Large gun safe](docs/img/nr_gunsafe_xl.png) | ![GTA gun rack](docs/img/prop_cs_gunrack.webp) | |
| `nr_gunsafe_xl` | `prop_cs_gunrack` (GTA default) | |

Besides the 7 custom props, GTA's own **`prop_cs_gunrack`** comes configured out of the box: 10 slots measured for every whip_gunny weapon, so any of these racks in a map, an MLO or placed with `/gunrack` works with no extra setup. Turn it off with `Config.UseGtaRack = false`.

## Features

- **Store weapon:** with a weapon in hand, the rack's prompt shows "Store weapon". A ghost copy of the weapon shows the slot, **← →** pick another, **E** stores it and **Backspace** cancels.
- **Take weapon:** with free hands, "Take weapon". The chosen weapon lifts a little, the arrows pick another and **E** puts it in your pockets.
- **On display:** everyone nearby sees the stored weapons on the rack, with attachments, magazine and tint.
- **Doors:** lockers open and close their doors (animated, synced for everyone). Weapons can only be stored and taken while the doors are open.
- **Safes with a code:** the first player to open a safe chooses its code (4 to 8 digits). The code is typed **on the model's own keypad**: the camera zooms in and you click the keys. Safes close by themselves 2 minutes after the last change. 5 wrong codes lock the player out for 60 s. The code is stored on the server as a hash.
- **Real slot rules:** every slot was measured against the geometry of every whip_gunny weapon. A wide weapon takes the room of its neighbours, and each slot only takes the weapons that fit it (long guns, SMGs, pistols).
- **Secure:** everything goes through the server (`SecureCallback` with validated parameters, distance, session, one change at a time per rack). The weapon moves in a single `StoreMove`, keeping its serial number, rounds and attachments.
- **GTA's default rack** (`prop_cs_gunrack`) is configured too, with 10 slots: any one in a map, an MLO or placed with `/gunrack` works right away.
- **Place racks** with `/gunrack` (staff): preview, rotate, raise/lower, and they are saved on the server.

## The props

| Model | What it is | Slots |
|---|---|---|
| `nr_gunrack_wall_a` | Wall rack with hooks, weapons lying in 2 columns | 10 |
| `nr_gunrack_wall_b` | Panel wall rack, weapons standing | 6 |
| `nr_gunrack_floor` | Floor rack, weapons standing and 4 pistols on the tower | 10 + 4 |
| `nr_gunlocker_mesh` | Locker with mesh doors, 2 SMGs and 1 long gun on top | 10 + 3 |
| `nr_gunlocker_steel` | Steel locker, 4 pistols on the shelf and 4 SMGs on the doors | 6 + 8 |
| `nr_gunsafe` | Safe with a code, 2 pistols in the door holsters | 5 + 2 |
| `nr_gunsafe_xl` | Large safe with a code and 2 doors | 10 + 8 |
| `prop_cs_gunrack` | GTA's gun rack (can be turned off with `Config.UseGtaRack`) | 10 |

The models and textures are original, made from scratch in Blender with Sollumz.

## Requirements

- [whip_core](https://github.com/WHIPFX/whip_core) 1.0 or newer
- [whip_gunny](https://github.com/WHIPFX/whip_gunny)

## Installation

1. Put the `norte_gunracks` folder in `resources/` (for example `resources/[norte]/norte_gunracks`).
2. In `server.cfg`, after WHIP and whip_gunny:
   ```cfg
   ensure norte_gunracks
   add_ace group.admin norte_gunracks.place allow
   ```
3. Restart the server.

> **Careful when restarting:** restarting `norte_gunracks` unloads the models. Players who can see a rack at that moment may crash. Restart it with players away from the racks, or with the server empty.

## Putting racks in the world

Any prop of these models in the world works as a rack, wherever it comes from:

- **`/gunrack`** (staff with `norte_gunracks.place`): opens the list of models. It also takes a model name: `/gunrack nr_gunsafe`. The prop shows as a ghost where the camera points. The **mouse wheel** rotates it (with **Shift**, fine), **PageUp/PageDown** raise and lower it, **E** places it and **Backspace** cancels. Placed racks are saved on the server and shown to everyone.
- **`/gunrack remove`**: removes the nearest placed rack (within 3 m). Only **empty** racks can be removed, so no weapon is lost.
- **Maps (`.ymap`) and other resources:** just put the prop there. The rack is identified by its model and position.

## Configuration

Everything is in [`config.lua`](config.lua): how close players must be to use a rack, doors and auto-close, safe codes (digits, tries, lockout), the place command and its permission, and each model's interaction point.

## How it works

- Each rack is identified by the prop's **model and position**, rounded to 10 cm. Weapons are kept in a locked, prop-less **whip_core container** (`norte_gunracks:<model>:<position>`), visible in the `/whip` container manager.
- The slot of each weapon on each prop is in [`data/props.lua`](data/props.lua), generated from the geometry of the whip_gunny weapon models. The `prop_cs_gunrack` slots are in [`data/prop_cs_gunrack.lua`](data/prop_cs_gunrack.lua).
- The drawn weapons are local objects on each client. To show attachments they use `CreateWeaponObject`, and they are reused instead of deleted (deleting these objects can crash GTA V Enhanced, [citizenfx/rfc #495](https://github.com/citizenfx/rfc/issues/495)).
- Inside interiors (MLOs), weapons and doors are put in the rack's room so they do not vanish depending on the camera angle.

## For other resources

Client exports:

| Export | Returns |
|---|---|
| `GetRackFit(model, weapon, slot)` | How a weapon sits in a slot: `{ offset, rot, on }`, or nil |
| `CanUseRackSlot(model, weapon, slot, occupied)` | `true`, or `false, why` |
| `GetRackSlotCount(model)` | How many slots the model has |
| `GetRackWeaponProp(weapon)` | The weapon's model (prop) |
| `SameRoom(obj, parent)` | Puts an object in another's interior room |
| `IgnoreEntity(entity, on)` | This resource stops handling that prop (for a rack with its own rules, e.g. a police locker) |

Shared export: `FitsInRack(model, { 'gunny_x', ... })`, whether all those weapons fit together.

A resource that uses the same models with its own rules can put their positions in `GlobalState.norte_gunracks_ignore = { { x, y, z }, ... }`: props within 1.5 m of them are ignored.

## License

[MIT](LICENSE). Use it, change it and share it freely. Credit to Norte Roleplay is welcome.
