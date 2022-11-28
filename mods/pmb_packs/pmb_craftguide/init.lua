local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_craftguide = {}

dofile(mod_path .. DIR_DELIM .. "recipe_cache.lua")
dofile(mod_path .. DIR_DELIM .. "formspecs.lua")
dofile(mod_path .. DIR_DELIM .. "craft_guide.lua")
