local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


aom_igm = {}

aom_igm.mod_storage = minetest.get_mod_storage()

-- menu system and API
dofile(mod_path .. "/settings.lua")
dofile(mod_path .. "/menu.lua")
-- TODO: separate settings system into own file

-- add settings
aom_igm.register_setting("sound_menu_volume", 1, "Menu volume")
aom_igm.register_setting("menu_technical_names", false, "Use technical names of settings")
-- add the inbuilt menu
dofile(mod_path .. "/menu_spec.lua")
-- add support to hook into the inventory screen
if minetest.get_modpath("pmb_inventory") then
    dofile(mod_path .. "/pmb_inventory_interface.lua")
end
