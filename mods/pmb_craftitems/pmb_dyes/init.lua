local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_dyes = {}

pmb_dyes.dye_list = {}

dofile(mod_path .. DIR_DELIM .. "dyes.lua")