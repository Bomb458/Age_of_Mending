
local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_muskets = {
    reload_time_mult = 1,
}

pmb_muskets.reload_time_mult = tonumber(minetest.settings:get("pmb_muskets_reload_time") or 1)

dofile(mod_path .. DIR_DELIM .. "reloader.lua")
dofile(mod_path .. DIR_DELIM .. "system.lua")

dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "parts.lua")

dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "pistol.lua")
dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "blunderbuss.lua")
dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "rifle.lua")
