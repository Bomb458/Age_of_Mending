
local function light_gain(player)
    local light = minetest.get_natural_light(player:get_pos(), 0.5)
    light = math.min(light, 14)
    light = math.max(light / 14, 0.0001)
    return light
end

local function do_rain_sound(player, meta)
    meta.light_gain = light_gain(player)
    if meta.sound_rain then
        minetest.sound_fade(meta.sound_rain, 0.5, 0)
    end
    meta.sound_rain = minetest.sound_play("pmb_weather_rain_medium", {
        gain = 0.0001,
        to_player = player:get_player_name(),
        loop = true,
        pitch = (meta.light_gain or 1) * 0.5 + 0.5,
        start_time = math.random() * 2 + 1
    })
    minetest.sound_fade(meta.sound_rain, 0.5, meta.light_gain)
end

local rain_spawn_size = 30

local function start_weather(player, meta, from_weather)
    if meta.active then return end
    meta.active = true

    meta.particlespawners[#meta.particlespawners+1] = minetest.add_particlespawner({
        amount = 100,
        time = 0,
        collisiondetection = true,
        collision_removal = true,
        object_collision = false,
        attached = player, -- to object ref
        vertical = true, -- If true face player using y axis only:-- If true face player using y axis only:
        texture = "pmb_weather_rain_heavy.png",
        playername = player:get_player_name(), -- only to this player
        glow = 0,
        minpos = vector.new(-rain_spawn_size, 15, -rain_spawn_size),
        maxpos = vector.new(rain_spawn_size, 20, rain_spawn_size),
        minvel = vector.new(-1, -20, -1),
        maxvel = vector.new(1, -10, 1),
        minacc = {x=0, y=0, z=0},
        maxacc = {x=0, y=0, z=0},
        minexptime = 3,
        maxexptime = 5,
        minsize = 50,
        maxsize = 50,
    })
    meta.particlespawners[#meta.particlespawners+1] = minetest.add_particlespawner({
        amount = 200,
        time = 0,
        collisiondetection = true,
        collision_removal = true,
        object_collision = false,
        attached = player, -- to object ref
        vertical = true, -- If true face player using y axis only:-- If true face player using y axis only:
        texture = "pmb_weather_rain_medium.png",
        playername = player:get_player_name(), -- only to this player
        glow = 0,
        minpos = vector.new(-rain_spawn_size*0.5, 15, -rain_spawn_size*0.5),
        maxpos = vector.new(rain_spawn_size*0.5, 20, rain_spawn_size*0.5),
        minvel = vector.new(-1, -20, -1),
        maxvel = vector.new(1, -10, 1),
        minacc = {x=0, y=0, z=0},
        maxacc = {x=0, y=0, z=0},
        minexptime = 3,
        maxexptime = 5,
        minsize = 10,
        maxsize = 10,
    })
    meta.particlespawners[#meta.particlespawners+1] = minetest.add_particlespawner({
        amount = 100,
        time = 0,
        collisiondetection = true,
        collision_removal = true,
        object_collision = false,
        attached = player, -- to object ref
        vertical = true, -- If true face player using y axis only:-- If true face player using y axis only:
        texture = "pmb_weather_rain.png",
        playername = player:get_player_name(), -- only to this player
        glow = 0,
        minpos = vector.new(-rain_spawn_size*0.2, 15, -rain_spawn_size*0.2),
        maxpos = vector.new(rain_spawn_size*0.2, 20, rain_spawn_size*0.2),
        minvel = vector.new(-1, -20, -1),
        maxvel = vector.new(1, -10, 1),
        minacc = {x=0, y=0, z=0},
        maxacc = {x=0, y=0, z=0},
        minexptime = 3,
        maxexptime = 5,
        minsize = 8,
        maxsize = 8,
    })
    player:set_sky({
        base_color = "#e3e3e3",
        type = "regular",
        clouds = true,
        sky_color = {
            day_sky = "#777777" ,
            day_horizon = "#333333",
            dawn_sky = "#5d5d5f" ,
            dawn_horizon = "#6e5766",
            night_sky = "#fff" ,
            night_horizon = "#fff",
            indoors = "#3b3b3b",
            fog_sun_tint = "#263965",
            fog_moon_tint = "#263965",
            fog_tint_type = "custom",
        }
    })
    player:set_clouds({
        density = 0.8,
        thickness = 20,
        ambient = "#111111",
        color = "#88888880",
        height = 100,
        speed = {x=4, z=2}
    })
    player:set_sun({
        visible = false,
        texture = "blank.png",
        sunrise_visible = true,
    })
    player:set_moon({
        visible = false,
    })
    do_rain_sound(player, meta)
    minetest.sound_fade(meta.sound_rain, 0.4, light_gain(player))
end

local function stop_weather(player, meta, to_weather)
    if not meta.active then return end
    meta.active = false
    for i, id in ipairs(meta.particlespawners) do
        minetest.delete_particlespawner(id)
    end
    minetest.sound_fade(meta.sound_rain, 0.5, 0)
    meta.particlespawners = {}
    meta.sound_rain = nil
end

pmb_weather.register_weather("heavy_rain", {
    biomes = {},
    chance = 10,
    min_duration = 120, -- sec
    max_duration = 340,
    light_factor = 0.3,
    on_enter_weather = function(player, meta, from_weather)
        local light = light_gain(player)
        if light < 0.1 then stop_weather(player, meta, "nil") return
        else start_weather(player, meta, "nil") end
    end,
    on_leave_weather = function(player, meta, to_weather)
        stop_weather(player, meta, to_weather)
        player:set_clouds()
        player:set_moon()
        player:set_sun()
    end,
    on_step = function(player, meta, dtime)
        meta.update_tick = (meta.update_tick or 1) - dtime
        if meta.update_tick <= 0 then
            meta.update_tick = 1
            local light = light_gain(player)
            if light < 0.1 then stop_weather(player, meta, "nil") return
            else start_weather(player, meta, "nil") end
            if light ~= meta.light_gain then
                do_rain_sound(player, meta)
            end
        end
    end,
    next_weather = {
        ["light_rain"] = 0.8
    },
    fallbacks = {
        "light_rain",
        "clear",
    },
})
