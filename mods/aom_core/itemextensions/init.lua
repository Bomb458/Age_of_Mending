local mod_name = core.get_current_modname()
local mod_path = core.get_modpath(mod_name)

ItemExtensions = {}

ItemExtensions._playerdata = {}
function ItemExtensions.pi(player)
	if not core.is_player(player) then return nil end
	local pi = ItemExtensions._playerdata[player]
	if not pi then pi = {}; ItemExtensions._playerdata[player] = pi end
	return pi
end

dofile(mod_path .. "/scripts/equipment.lua")
dofile(mod_path .. "/scripts/move_item.lua")
dofile(mod_path .. "/scripts/wieldevents.lua")
