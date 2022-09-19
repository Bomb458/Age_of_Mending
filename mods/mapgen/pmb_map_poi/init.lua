local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_map_poi = {
    has_dir = false,
}

dofile(mod_path .. DIR_DELIM .. "register.lua")
dofile(mod_path .. DIR_DELIM .. "generator.lua")

if not pmb_map_poi.checkdir() then
    pmb_map_poi.dir_init()
end