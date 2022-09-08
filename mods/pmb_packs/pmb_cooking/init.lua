local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_cooking = {}

dofile(mod_path .. DIR_DELIM .. "node_sounds.lua")
dofile(mod_path .. DIR_DELIM .. "burners.lua")
dofile(mod_path .. DIR_DELIM .. "cookers.lua")
dofile(mod_path .. DIR_DELIM .. "nodes.lua")
dofile(mod_path .. DIR_DELIM .. "cooking.lua")
dofile(mod_path .. DIR_DELIM .. "recipes.lua")
