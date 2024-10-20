local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

COMPAT = {}

dofile(mod_path .. "/scripts/api.lua")