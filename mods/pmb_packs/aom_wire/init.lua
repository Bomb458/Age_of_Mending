local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

aom_wire = {}

dofile(mod_path .. "/api.lua")
dofile(mod_path .. "/wirecutter.lua")
dofile(mod_path .. "/nodes/button.lua")
dofile(mod_path .. "/nodes/gear_lever.lua")




