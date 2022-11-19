
local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_soil = {
    grass_grow_time = 300
}

dofile(mod_path .. DIR_DELIM .. "scripts.lua")
dofile(mod_path .. DIR_DELIM .. "nodes.lua")
dofile(mod_path .. DIR_DELIM .. "abms.lua")
