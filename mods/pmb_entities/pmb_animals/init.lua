local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_animals = {}

dofile(mod_path .. DIR_DELIM .. "items" .. DIR_DELIM .. "animal_items.lua")
dofile(mod_path .. DIR_DELIM .. "mobs" .. DIR_DELIM .. "wolf.lua")

-- set mobcap
if pmb_mob_spawn and pmb_mob_spawn.cap.nature then
    pmb_mob_spawn.cap.nature.max = 40
end
