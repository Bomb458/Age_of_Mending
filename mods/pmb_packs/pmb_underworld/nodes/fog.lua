
minetest.register_node("pmb_underworld:fog", {
    description = "Lava Rock",
    groups = { item_underworld_fog = 1, underworld = 1, solid = 0, suffocates = 0 },
    tiles = {"pmb_underworld_fog.png^[opacity:50"},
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
