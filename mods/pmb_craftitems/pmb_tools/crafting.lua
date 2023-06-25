local materials = {
    stone = "pmb_stone:cobble",
    bronze = "pmb_items:bronze_bar",
    iron = "pmb_items:iron_bar",
    diamond = "pmb_items:diamond",
}

-- Pickaxes
for mat, item in pairs(materials) do

    pmb_tcraft.register_craft({
        output = "pmb_tools:" .. mat .. "_pickaxe",
        items = {
            [item..""] = 3,
            ["pmb_items:stick"] = 2,
        },
    })

    pmb_tcraft.register_craft({
        output = "pmb_tools:" .. mat .. "_axe",
        items = {
            [item..""] = 3,
            ["pmb_items:stick"] = 2,
        },
    })

    pmb_tcraft.register_craft({
        output = "pmb_tools:" .. mat .. "_shovel",
        items = {
            [item..""] = 3,
            ["pmb_items:stick"] = 2,
        },
    })
end

pmb_tcraft.register_group_craft({
    output = "pmb_tools:" .. "wooden" .. "_pickaxe",
    items = {
        ["pmb_items:stick"] = 2,
    },
    group = "planks",
    group_count = 3
})

pmb_tcraft.register_group_craft({
    output = "pmb_tools:" .. "wooden" .. "_shovel",
    items = {
        ["pmb_items:stick"] = 2,
    },
    group = "planks",
    group_count = 3
})

pmb_tcraft.register_group_craft({
    output = "pmb_tools:" .. "wooden" .. "_axe",
    items = {
        ["pmb_items:stick"] = 2,
    },
    group = "planks",
    group_count = 3
})
