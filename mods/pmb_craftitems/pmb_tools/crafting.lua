minetest.register_craft({
    output = "pmb_tools:wooden_pickaxe",
    recipe = {
        { "group:planks", "group:planks", "group:planks" },
        { "", "pmb_items:stick", "" },
        { "", "pmb_items:stick", "" },
    },
})

minetest.register_craft({
    output = "pmb_tools:stone_pickaxe",
    recipe = {
        { "pmb_stone:cobble", "pmb_stone:cobble", "pmb_stone:cobble" },
        { "", "pmb_items:stick", "" },
        { "", "pmb_items:stick", "" },
    },
})

minetest.register_craft({
    output = "pmb_tools:wooden_axe",
    recipe = {
        { "group:planks", "group:planks" },
        { "group:planks", "pmb_items:stick" },
        { "", "pmb_items:stick" },
    },
})

minetest.register_craft({
    output = "pmb_tools:stone_axe",
    recipe = {
        { "pmb_stone:cobble", "pmb_stone:cobble" },
        { "pmb_stone:cobble", "pmb_items:stick"},
        { "", "pmb_items:stick"},
    },
})

minetest.register_craft({
    output = "pmb_tools:wooden_axe",
    recipe = {
        { "group:planks", "group:planks" },
        { "pmb_items:stick", "group:planks" },
        { "pmb_items:stick", "" },
    },
})

minetest.register_craft({
    output = "pmb_tools:stone_axe",
    recipe = {
        { "pmb_stone:cobble", "pmb_stone:cobble" },
        { "pmb_items:stick", "pmb_stone:cobble" },
        { "pmb_items:stick", "" },
    },
})

minetest.register_craft({
    output = "pmb_tools:wooden_shovel",
    recipe = {
        { "group:planks"},
        { "pmb_items:stick" },
        { "pmb_items:stick"},
    },
})

minetest.register_craft({
    output = "pmb_tools:stone_shovel",
    recipe = {
        { "pmb_stone:cobble"},
        { "pmb_items:stick"},
        { "pmb_items:stick"},
    },
})