
local pl = {}

local function check_player(player)
    local pi = pl[player]
    if not pi then pi = {}; pl[player] = pi end
    return pi
end

function aom_climate.wind.get_wind_pitch_gain(pos)
    local wind_dir = aom_climate.wind.get_wind_dir(pos, false)
    local wind_strength = vector.length(wind_dir) - 0.3
    local light = minetest.get_natural_light(pos, 0.5) or 0
    local pitch = math.max(0.3, 0.5 + (light/14) * 0.5)
    local gain = (light/14) * wind_strength * 0.2
    if gain < 0.0000001 then gain = 0.0000001 end
    return pitch, gain
end

local fade_factor = 0.4
function aom_climate.wind.do_sound_player(player, dtime)
    local pi = check_player(player)
    local pos = aom_climate.get_eyepos(player)
    local setting = aom_climate.get_setting(player, "climate_wind_volume", 0)
    local pitch, gain = aom_climate.wind.get_wind_pitch_gain(pos)
    if setting <= 0 then
        if pi.id_main then
            minetest.sound_fade(pi.id_main, fade_factor, 0) -- delete
        end
        return
    end
    if not pi.id_main then
        pi.id_main = minetest.sound_play("aom_climate_wind", {
            gain = 0.00001,
            pitch = pitch,
            loop = true,
        })
    elseif math.abs((pi.pitch_main or pitch) - pitch) > 0.02 then
        minetest.sound_fade(pi.id_main, fade_factor, 0) -- delete
        pi.id_main = minetest.sound_play("aom_climate_wind", {
            gain = 0.00001,
            pitch = pitch,
            loop = true,
        })
    end
    pi.pitch_main = pitch or 1
    minetest.sound_fade(pi.id_main, fade_factor, gain * setting)
end

local _t = 0
minetest.register_globalstep(function(dtime)
    if _t > 0 then _t = _t - dtime; return else _t = _t + 0.1 end
    for i, player in ipairs(minetest.get_connected_players()) do
        aom_climate.wind.do_sound_player(player, dtime)
    end
end)
