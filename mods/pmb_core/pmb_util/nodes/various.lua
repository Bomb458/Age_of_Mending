
minetest.register_node("pmb_util:barrier", {
    description = "barrier",
    groups = { not_in_creative_inventory = 1, solid = 1, blast_resistance = -1 },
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
