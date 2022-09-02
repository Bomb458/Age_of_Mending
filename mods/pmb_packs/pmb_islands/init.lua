local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_islands = {}
pmb_islands.min = pmb_vars.overworld.sea_level -10
pmb_islands.max = pmb_vars.overworld.sea_level + 500
pmb_islands.level = pmb_vars.overworld.sea_level + 40

dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "biomes.lua")
dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "base_terrain.lua")
dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "decorations.lua")
