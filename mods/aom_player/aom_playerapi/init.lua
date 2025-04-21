local mod_name = core.get_current_modname()
local mod_path = core.get_modpath(mod_name)

aom_playerapi = {}
aom_playerapi.pl = {} -- player data (non-persistent)

dofile(mod_path .. "/scripts/system.lua")
dofile(mod_path .. "/scripts/settings.lua")
dofile(mod_path .. "/scripts/physics.lua")
dofile(mod_path .. "/scripts/fov.lua")
dofile(mod_path .. "/scripts/stair_slowness.lua")

dofile(mod_path .. "/extras/statuses.lua")
