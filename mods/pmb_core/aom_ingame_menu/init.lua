local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


aom_igm = {}

aom_igm.mod_storage = minetest.get_mod_storage()


dofile(mod_path .. "/menu.lua")
dofile(mod_path .. "/menu_spec.lua")

-- if minetest.get_modpath("pmb_inventory") then
--     dofile(mod_path .. "/pmb_inventory_interface.lua")
-- end
