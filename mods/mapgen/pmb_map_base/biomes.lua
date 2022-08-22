
local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

dofile(mod_path .. DIR_DELIM .. "biomes" .. DIR_DELIM .. "grasslands.lua")
dofile(mod_path .. DIR_DELIM .. "biomes" .. DIR_DELIM .. "oak_forest.lua")
dofile(mod_path .. DIR_DELIM .. "biomes" .. DIR_DELIM .. "ash_forest.lua")
dofile(mod_path .. DIR_DELIM .. "biomes" .. DIR_DELIM .. "oak_forest_dense.lua")
dofile(mod_path .. DIR_DELIM .. "biomes" .. DIR_DELIM .. "ocean.lua")