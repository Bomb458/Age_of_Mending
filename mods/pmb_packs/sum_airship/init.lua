local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

dofile(mod_path .. "/balloon.lua")
dofile(mod_path .. "/items.lua")

-- compatability
if minetest.get_modpath("pmb_tcraft") then
    dofile(mod_path .. "/compatability/aom.lua")
elseif minetest.get_modpath("default") then
    dofile(mod_path .. "/compatability/mtg.lua")
elseif minetest.get_modpath("mcl_core") then
    dofile(mod_path .. "/compatability/mcl.lua")
end
