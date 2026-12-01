-- norte_gunracks — depois dos ficheiros de itens do whip_gunny (os dois lados)
--
-- GunRacks é o único global do recurso além do Config:
--   GunRacks.Gunny          os dados do whip_gunny: Weapons, Magazines, Attachments, WeaponAttachments
--   GunRacks.Props          os lugares dos 7 props (data/props.lua)
--   GunRacks.GtaRackSlots   os lugares do prop_cs_gunrack (data/prop_cs_gunrack.lua)
--   GunRacks.Types ...      as regras dos lugares (shared/racks.lua)
GunRacks = {
    Gunny = Config,
}
Config = nil
