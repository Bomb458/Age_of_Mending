
pmb_tcraft.register_craft({
    output = "sum_airship:canvas_roll",
    items = {
        ["pmb_items:plant_fibre"] = 4,
    }
})
pmb_tcraft.register_group_craft({
    output = "sum_airship:hull",
    items = {
        ["pmb_items:iron_sheet"] = 4,
    },
    group = "planks",
    group_count = 5
})
pmb_tcraft.register_craft({
    output = "sum_airship:airship",
    items = {
        ["sum_airship:canvas_roll"] = 4,
        ["sum_airship:hull"] = 1,
        ["pmb_items:iron_bar"] = 4,
    }
})
