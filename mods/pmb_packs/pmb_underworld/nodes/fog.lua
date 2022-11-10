local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

minetest.register_node("pmb_underworld:fog", {
    description = pmb_util.desc(S("Fog"), "grey"),
    groups = { item_underworld_fog = 1, underworld = 1, solid = 0, suffocates = 0 },
    tiles = {"pmb_underworld_fog.png^[colorize:#7024d040:255"},
    use_texture_alpha = "blend",
    -- drawtype = 'liquid',
    paramtype = 'light',
    drawtype = "glasslike",
    floodable = true,
    pointable = false,
    -- move_resistance = 1,
    walkable = false,
    buildable_to = true,
    drop = "",
    -- sounds = pmb_sounds.default_stone(),
    light_source = pmb_underworld.lava_rock_light,
})

minetest.register_node("pmb_underworld:fog_10", {
    description = pmb_util.desc(S("Fog"), "grey"),
    groups = { item_underworld_fog = 1, underworld = 1, solid = 0, suffocates = 0 },
    tiles = {"pmb_underworld_fog.png^[colorize:#7024d040:255"},
    use_texture_alpha = "blend",
    -- drawtype = 'liquid',
    paramtype = 'light',
    drawtype = "glasslike",
    floodable = true,
    pointable = false,
    -- move_resistance = 1,
    walkable = false,
    buildable_to = true,
    drop = "",
    -- sounds = pmb_sounds.default_stone(),
    light_source = 10,
})
