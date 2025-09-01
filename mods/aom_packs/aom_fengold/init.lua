local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

aom_fengold = {}

-- items
dofile(mod_path .. "/items" .. "/gilding.lua")

-- nodes
dofile(mod_path .. "/nodes" .. "/gilded.lua")

