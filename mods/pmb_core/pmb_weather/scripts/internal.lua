local clamp = function(a, min, max)
    return math.min(math.max(a, min), max)
end

local regw = pmb_weather.regisered_weathers

local new_meta = function() return {
    age = 0,
} end

local wbiome = {
    default = "clear"
}

local chance_total = 0

local pl = {}

local current_weather_instance = nil
local current_def = nil

local function fix_timeofday(player, factor)
    local real_time = minetest.get_timeofday()
    local bullshit_time = 0
    -- don't ask.
    if real_time > 0.5 then
        bullshit_time = 1 - clamp((real_time - 0.7) / 0.1, 0, 1)
    else
        bullshit_time = (real_time - 0.15) / 0.1
    end
    pl[player].light_factor = (pl[player].light_factor) * 0.95 + (factor or 1) * 0.05
    bullshit_time = clamp(bullshit_time, 0.2, 1) * pl[player].light_factor
    bullshit_time = clamp(bullshit_time, 0.1, 1)
    if math.abs(bullshit_time - pl[player].last_bullshit_time) > 0.01 then
        player:override_day_night_ratio(bullshit_time)
    end
end

--------------------------------------------
-- player meta
--------------------------------------------

local function check_player(player)
    if not pl[player] then
        pl[player] = {
            weather = "",
            particlespawners = {},
            sounds = {},
            light_factor = 0.5,
            last_bullshit_time = 0.5
        }
        player:set_lighting({ shadows = { intensity = tonumber(minetest.settings:get("pmb_shadow_intensity") or 0.33) } })
    end
end

function pmb_weather.on_player_enter_weather(player, weatherdef)
    weatherdef.on_enter_weather(player, pl[player], pl[player].weather)
end
function pmb_weather.on_player_leave_weather(player, weatherdef)
    weatherdef.on_leave_weather(player, pl[player], pl[player].weather)
end
local update_tick = 0.1
function pmb_weather.on_player_step_weather(player, weatherdef, dtime)
    weatherdef.on_step(player, pl[player], dtime)
    if update_tick > 0 then update_tick = update_tick - dtime return else update_tick = 0.1 end
    fix_timeofday(player, weatherdef.light_factor)
end

minetest.register_on_leaveplayer(function(player, timed_out)
    pmb_weather.on_player_leave_weather(player, regw[pl[player].weather])
end)

local function do_player_weather(player, dtime)
    check_player(player)
    local pos = player:get_pos()
    local biomemeta = minetest.get_biome_data(pos) or {}
    local biome_weather_name = wbiome[minetest.get_biome_name(biomemeta.biome)] or "clear"
    local new_weatherdef = assert(regw[biome_weather_name], "ERROR: No weather def with name "..biome_weather_name)
    local old_weatherdef = regw[pl[player].weather]

    if biome_weather_name ~= pl[player].weather then
        if old_weatherdef then
            pmb_weather.on_player_leave_weather(player, old_weatherdef)
        end
        pmb_weather.on_player_enter_weather(player, new_weatherdef)
        pl[player].weather = biome_weather_name
    else
        pmb_weather.on_player_step_weather(player, new_weatherdef, dtime)
    end
end



--------------------------------------------
-- weather ticks
--------------------------------------------

-- generate a weather instance used to tick weather
local function new_weather_instance(weather_name)
    local d = regw[weather_name] or regw["clear"]
    return {
        name = weather_name,
        fallbacks = d.fallbacks,
        time = (math.random() * (d.max_duration - d.min_duration)) + d.min_duration,
    }
end

local function propagate_biomes()
    for biome_name, old_weather_name in pairs(wbiome) do
        if (#current_def.biomes == 0) or table.indexof(current_def.biomes, biome_name) then
            wbiome[biome_name] = current_weather_instance.name
        else
            for k, fallback in pairs(current_def.fallbacks) do
                if biome_name == fallback then
                    wbiome[biome_name] = fallback
                    break
                end
            end
        end
    end
end

-- set weather to something
function pmb_weather.set_weather(weather_name)
    local ins = new_weather_instance(weather_name)
    current_weather_instance = ins
    current_def = regw[weather_name]
    world_storage:set_key("pmb_weather", "current_weather", current_weather_instance)
    propagate_biomes()
end

-- NOT IMPLEMENTED
function pmb_weather.get_random_weather()
    local threshold = math.random(chance_total)
    local cur = 0
    for wname, def in pairs(regw) do
        cur = cur + def.chance
        if cur >= threshold then
            pmb_weather.set_weather(wname)
            return true
        end
    end
    pmb_weather.set_weather("clear")
end

-- try to get existing weather from world storage
local function load_weather_from_storage(skip)
    current_weather_instance = (not skip) and world_storage:get_key("pmb_weather", "current_weather")
    if not current_weather_instance then
        pmb_weather.set_weather("clear")
    else
        current_def = regw[current_weather_instance.name]
        propagate_biomes()
    end
end

local function tick_weather(dtime)
    if not current_weather_instance then return end
    current_weather_instance.time = current_weather_instance.time - dtime
    if current_weather_instance.time <= 0 then
        local to_weather = ""
        if current_def.next then
            for wname, chance in pairs(current_def.next) do
                if math.random() < chance then
                    to_weather = wname
                    pmb_weather.set_weather(wname)
                    break
                end
            end
        end
        if to_weather == "" then
            pmb_weather.get_random_weather()
        end
    end
end

function pmb_weather.register_weather(name, def)
    chance_total = chance_total + def.chance
    regw[name] = def
end

pmb_weather.register_weather("clear", {
    biomes = {},
    chance = 100,
    min_duration = 240, -- sec
    max_duration = 600,
    on_enter_weather = function(player, meta, from_weather)
        player:set_sky({
            base_color = "#ffffff",
            type = "regular",
            clouds = true,
            sky_color = {
                day_sky = "#61b5f5" ,
                day_horizon = "#90d3f6",
                dawn_sky = "#b4bafa" ,
                dawn_horizon = "#bac1f0",
                night_sky = "#006bff" ,
                night_horizon = "#4090ff",
                indoors = "#263965",
                fog_sun_tint = "#f47d1d",
                fog_moon_tint = "#7f99cc",
                fog_tint_type = "custom",
            }
        })
        player:set_clouds()
    end,
    on_leave_weather = function(player, meta, to_weather)
        -- do nothing I guess?
    end,
    on_step = function(player, dtime, meta)
    end,
    fallbacks = {
    },
})

local function get_biomes()
    for name, def in pairs(minetest.registered_biomes) do
        wbiome[name] = {}
    end
end


--------------------------------------------
-- global
--------------------------------------------

local function on_step(dtime)
    if not current_weather_instance then return end
    tick_weather(dtime)

    for i, player in pairs(minetest.get_connected_players()) do
        do_player_weather(player, dtime)
    end
end

minetest.register_on_mods_loaded(function()
    get_biomes()
    load_weather_from_storage()
    -- pmb_weather.set_weather("heavy_rain")
    -- pmb_weather.set_weather("light_rain")
    -- pmb_weather.set_weather("clear")
    minetest.register_globalstep(on_step)
end)



minetest.register_chatcommand("weather", {
    params = "",
    description = "weather [weather name]",
    privs = { server = 1 },
    func = function(name, param)

        local splitparam = string.split(param, " ", true)
        local weather_name = splitparam[1]

        local def = regw[weather_name]
        if def then
            pmb_weather.set_weather(weather_name)
            if #splitparam > 1 then
                local time = tonumber(splitparam[2])
                if time then
                    current_weather_instance.time = time
                    return true, "Weather set to "..weather_name.." for "..tostring(time).." seconds"
                end
            end
            return true, "Weather set to "..weather_name
        end

        local list = ""
        for wname, wdef in pairs(regw) do
            list = list..wname.."\n"
        end
        return false, "Weather list: \n"..list
    end
})
