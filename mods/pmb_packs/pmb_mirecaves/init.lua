local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_mirecaves = {}
pmb_mirecaves.max = pmb_vars.overworld.sea_level
pmb_mirecaves.min = pmb_vars.overworld.alt_min

pmb_mirecaves.biome_list = {}

-- nodes
dofile(mod_path .. DIR_DELIM .. "nodes" .. DIR_DELIM .. "workaround.lua")
dofile(mod_path .. DIR_DELIM .. "mapgen" .. DIR_DELIM .. "clearer.lua")
dofile(mod_path .. DIR_DELIM .. "mapgen" .. DIR_DELIM .. "streams.lua")
dofile(mod_path .. DIR_DELIM .. "mapgen" .. DIR_DELIM .. "cleaner.lua")
-- dofile(mod_path .. DIR_DELIM .. "nodes" .. DIR_DELIM .. "chest.lua")