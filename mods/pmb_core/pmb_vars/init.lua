local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_vars = {}

dofile(mod_path .. DIR_DELIM .. "vars" .. DIR_DELIM .. "world.lua")
dofile(mod_path .. DIR_DELIM .. "vars" .. DIR_DELIM .. "settings.lua")

