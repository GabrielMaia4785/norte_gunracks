-- norte_gunracks — antes dos ficheiros de itens do whip_gunny (os dois lados)
--
-- Os items/*.lua do whip_gunny são tabelas sem código que escrevem em Config.Calibers, Config.Weapons,
-- Config.Magazines, Config.Attachments e Config.WeaponAttachments. O fxmanifest carrega-os a seguir a este ficheiro,
-- e gunny_end.lua passa-os para GunRacks.Gunny. O Config deste recurso (config.lua) vem depois.
Config = {}
