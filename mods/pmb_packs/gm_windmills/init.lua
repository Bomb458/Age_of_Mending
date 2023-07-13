

local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

gm_windmills = {}

local _size = vector.new(40, 40, 40)
gm_windmills.game_origin = vector.new(25000, 25000, 25000)
gm_windmills.maxp = vector.add(gm_windmills.game_origin, _size)
gm_windmills.minp = vector.subtract(gm_windmills.game_origin, _size)
-- waiting, generating, lobby, underway, endscreen
gm_windmills.gamestate = "waiting"

dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "mapgen.lua")
dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "gamemode.lua")

dofile(mod_path .. DIR_DELIM .. "nodes" .. DIR_DELIM .. "windmill.lua")
