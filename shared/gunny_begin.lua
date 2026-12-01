-- norte_gunracks — before the whip_gunny item files (shared)
--
-- whip_gunny's items/*.lua are plain tables that write to Config.Calibers, Config.Weapons, Config.Magazines,
-- Config.Attachments and Config.WeaponAttachments. fxmanifest.lua loads them right after this file, and gunny_end.lua
-- moves them to GunRacks.Gunny. This resource's own Config (config.lua) comes after that.
Config = {}
