
local has_aom_igm = minetest.get_modpath("aom_igm")
if has_aom_igm then
    aom_settings.register_setting("sound_weather_volume", 1, "Weather volume")
end
pmb_weather.aom_igm_get_setting = function (player, settingname, default)
    if not has_aom_igm then return default end
    return aom_settings.get_setting(player, settingname)
end
