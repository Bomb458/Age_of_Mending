local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

aom_trees = {}

dofile(mod_path .. "/saplings.lua")
dofile(mod_path .. "/abms.lua")