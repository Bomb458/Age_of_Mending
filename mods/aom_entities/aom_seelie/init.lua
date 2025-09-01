local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

aom_seelie = {}

dofile(mod_path .. "/nodes" .. "/seelie_shrine.lua")
