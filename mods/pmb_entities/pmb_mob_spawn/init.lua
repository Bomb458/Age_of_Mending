local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_mob_spawn = {
               enabled = false,
            spawn_dist = {min=30, max=100}, -- spawns can happen in this range
    despawn_dist_force = 128, -- mobs always despawn at this dist
          despawn_dist = 30, -- mobs sometimes despawn at this dist
        despawn_chance = 0.1,
                mobcap = 200, -- hard max for all mobs of any type
          spawn_rarity = 0.1, -- per second
           spawn_tries = 10, -- tries per sec
}
pmb_mob_spawn.enabled = minetest.settings:get_bool("pmb_mob_spawning") or false

-- contains all grouped caps
pmb_mob_spawn.cap = {
        all = {max = 100, cur = 0},
    hostile = {max = 40, cur = 0},
    passive = {max = 40, cur = 0},
}

dofile(mod_path .. DIR_DELIM .. "spawn_rule_register.lua")
dofile(mod_path .. DIR_DELIM .. "spawn_rule_helpers.lua")
dofile(mod_path .. DIR_DELIM .. "spawner.lua")

