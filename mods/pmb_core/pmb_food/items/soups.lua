local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("pmb_food:wooden_bowl_mushroom_soup", {
	description = S("Mushroom Soup"),
	inventory_image = "pmb_wooden_bowl.png^pmb_mushroom_soup.png",
	groups = { item_wooden_bowl_mushroom_soup = 1, craftitem = 1, soup = 1, },
    on_secondary_use = pmb_food.eat({
        ["regeneration_3"] = 3*4+1,
        ["regeneration_8"] = 8*4+1,
    }, "pmb_items:wooden_bowl"),
    on_place = pmb_food.eat({
        ["regeneration_3"] = 3*4+1,
        ["regeneration_8"] = 8*4+1,
    }, "pmb_items:wooden_bowl")
})
minetest.register_craft({
    output = "pmb_food:wooden_bowl_mushroom_soup",
    type = "shapeless",
    recipe = {
        "pmb_items:wooden_bowl",
        "group:mushroom",
        "group:mushroom"
    },
})

minetest.register_alias("pmb_items:wooden_bowl_mushroom_soup", "pmb_food:wooden_bowl_mushroom_soup")


-- pumpkin soup
minetest.register_craftitem("pmb_food:wooden_bowl_pumpkin_soup", {
	description = S("Mushroom Soup"),
	inventory_image = "pmb_wooden_bowl.png^pmb_pumpkin_soup.png",
	groups = { item_wooden_bowl_pumpkin_soup = 1, craftitem = 1, soup = 1, },
    on_secondary_use = pmb_food.eat({
        ["regeneration_3"] = 3*4+1,
        ["regeneration_8"] = 8*4+1,
    }, "pmb_items:wooden_bowl"),
    on_place = pmb_food.eat({
        ["regeneration_3"] = 3*4+1,
        ["regeneration_8"] = 8*4+1,
    }, "pmb_items:wooden_bowl")
})
minetest.register_craft({
    output = "pmb_food:wooden_bowl_pumpkin_soup",
    recipe = {
        {"pmb_food:pumpkin_cooked"},
        {"pmb_items:wooden_bowl"},
    },
})



