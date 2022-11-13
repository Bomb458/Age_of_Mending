local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_hud = {}

minetest.hud_replace_builtin("health", {
    hud_elem_type = "statbar",
    position = {x=0.5, y=1},
    name = "health",
    text = "pmb_health_full.png",
    text2 = "pmb_health_empty.png",
    z_index = 900,
    number = 13,
    item = 20,
    size = {x = 24, y = 24},
    direction = 1,
    offset = {x = -18 - 30 - 8, y = -93}
})

minetest.hud_replace_builtin("breath", {
    hud_elem_type = "statbar",
    position = {x=0.5, y=1},
    name = "breath",
    text = "pmb_breath_full.png",
    text2 = "pmb_breath_empty.png",
    z_index = 900,
    number = 13,
    item = 20,
    size = {x = 24, y = 24},
    -- direction = 1,
    offset = {x = 18 + 30 - 16, y = -93},
})

minetest.register_on_joinplayer(function(player)
    -- player:hud_add({
    --     hud_elem_type = "image",
    --     alignment = {x=-1, y=0},
    --     position = {x=0.5, y=1},
    --     name = "health_bg",
    --     text = "pmb_health_bg.png^[opacity:100",
    --     z_index = 899,
    --     scale = {x = 2, y = 2},
    --     offset = {x = 10, y = 22-32-4},
    -- })
    -- hotbar bg
    player:hud_add({
        hud_elem_type = "image",
        alignment = {x=0, y=1},
        position = {x=0.5, y=1},
        name = "health_bg",
        text = "pmb_hotbar_bg.png",
        z_index = 800,
        scale = {x = 1, y = 1},
        offset = {x = 0, y = -91},
    })
    -- player:set_properties({
    --     breath_max = 10,
    -- })
end)
