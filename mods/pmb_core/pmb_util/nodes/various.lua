
minetest.register_node("pmb_util:barrier", {
    description = "barrier",
    groups = { solid = 1, blast_resistance = -1 },
    paramtype = 'light',
    drawtype = "airlike",
    sunlight_propagates = true,
    floodable = false,
    pointable = false,
    walkable = true,
    buildable_to = false,
    diggable = false,
    drop = "",
})

minetest.register_node("pmb_util:temp_air", {
    description = "for schematics",
    groups = { blast_resistance = -1, dig_immediate = 3, no_mapgen = 1, },
    paramtype = 'light',
    drawtype = "nodebox",
    node_box = {
        type = "fixed",
        fixed = {
            -1/16, -1/16, -1/16,
             1/16,  1/16,  1/16,
        },
    },
    tiles = {"blank.png^[noalpha^[colorize:#fea:255"},
    sunlight_propagates = true,
    floodable = false,
    pointable = true,
    walkable = false,
    buildable_to = true,
    diggable = true,
    drop = "",
})
