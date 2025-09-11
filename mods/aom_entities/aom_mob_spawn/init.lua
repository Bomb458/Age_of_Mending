local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

aom_mob_spawn = {
               enabled = false,
            spawn_dist = {min=30, max=110}, -- spawns can happen in this range
    despawn_dist_force = 128, -- mobs always despawn at this dist
          despawn_dist = 70, -- mobs sometimes despawn at this dist
        despawn_chance = 0.03,
                mobcap = 100, -- hard max for all mobs of any type
          spawn_rarity = 1, -- per second
           spawn_tries = 5, -- tries per sec
               version = 1
}

aom_mob_spawn.enabled = minetest.settings:get_bool("aom_mob_spawning", true)

local has_aom_settings = (minetest.get_modpath("aom_settings") ~= nil)
if has_aom_settings then
    aom_settings.register_setting("gameplay_mob_spawning", true, S("Mob spawning"), "server")
    aom_mob_spawn.enabled = aom_settings.get_setting(nil, "gameplay_mob_spawning", true)
    aom_settings.register_on_change_setting("gameplay_mob_spawning", function(player, settingname, new_value, old_value)
        aom_mob_spawn.enabled = new_value
    end)
end

-- contains all grouped caps
aom_mob_spawn.cap = {
        all = {max = 100, cur = 0},
    hostile = {max = 0, cur = 0}, -- modified on the fly with `core.get_gametime()`
    passive = {max = 20, cur = 0},
}

dofile(mod_path .. "/spawn_rule_register.lua")
dofile(mod_path .. "/spawn_rule_helpers.lua")
dofile(mod_path .. "/spawner.lua")

minetest.register_chatcommand("mob_spawning", {
    params = "",
    description = S("Turns on or off mob spawning"),
    privs = { server = 1 },
    func = function(name, param)
        if param == "off" then
            aom_mob_spawn.enabled = false
            if has_aom_settings then aom_settings.set_setting(nil, "gameplay_mob_spawning", false) end
        elseif param == "on" then
            aom_mob_spawn.enabled = true
            if has_aom_settings then aom_settings.set_setting(nil, "gameplay_mob_spawning", true) end
        else
            return true, "Mob spawning for this world is currently |" ..
            ((aom_mob_spawn.enabled and "enabled") or "disabled") .. "|"
        end
        return true, "Mob spawning for this world has been set to |" ..
        ((aom_mob_spawn.enabled and "enabled") or "disabled") .. "|"
    end
})
