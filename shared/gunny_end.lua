-- norte_gunracks — after the whip_gunny item files (shared)
--
-- GunRacks is the resource's only global besides Config:
--   GunRacks.Gunny          whip_gunny's data: Weapons, Magazines, Attachments, WeaponAttachments
--   GunRacks.Props          the slots of the 7 props (data/props.lua)
--   GunRacks.GtaRackSlots   the slots of prop_cs_gunrack (data/prop_cs_gunrack.lua)
--   GunRacks.Types ...      the slot rules (shared/racks.lua)
GunRacks = {
    Gunny = Config,
}
Config = nil
