local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "fill.lua")
if minetest.get_modpath("pmb_util") then
    dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "teleport_to.lua")
else
    minetest.log("warning", " ["..mod_name.."] need pmb_util mod to load teleport rod")
end
