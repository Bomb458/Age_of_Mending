
local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

wield3d = {}

local pl = {}
function wield3d.check_player(player)
    local pi = pl[player]
    if not pi then pi = {}; pl[player] = pi end
    return pi
end

dofile(mod_path .. "/wield.lua")
