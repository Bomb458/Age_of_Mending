local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_pipes = {}

dofile(mod_path .. DIR_DELIM .. "pipe_system.lua")
dofile(mod_path .. DIR_DELIM .. "pipe.lua")
dofile(mod_path .. DIR_DELIM .. "siphon.lua")
