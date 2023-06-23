local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("pmb_food:baked_potato", {
    description = S("Baked potato"),
    inventory_image = "pmb_baked_potato.png",
    groups = { item_baked_potato = 1, craftitem = 1, },
    on_secondary_use = pmb_food.eat({
        ["regeneration_3"] = 3*2+1,
        ["regeneration_8"] = 8*4+1,
    }),
    on_place = pmb_food.eat({
        ["regeneration_3"] = 3*2+1,
        ["regeneration_8"] = 8*4+1,
    })
})
pmb_cooking.register_cooking({
    raw = "pmb_flora:potato_seeds",
    cooked = "pmb_food:baked_potato",
    input_count = 1, -- optional or 1
    output_count = 1, -- optional or 1
    cook_time = 2,
    groups = {"cooker_boil"},
})

minetest.register_alias("pmb_items:baked_potato", "pmb_food:baked_potato")



-- pumpkin soup
minetest.register_craftitem("pmb_food:pumpkin_cooked", {
	description = S("Mushroom Soup"),
	inventory_image = "pmb_pumpkin_cooked.png",
	groups = { item_wooden_bowl_pumpkin_soup = 1, craftitem = 1, food = 1, },
    on_secondary_use = pmb_food.eat({
        ["regeneration_3"] = 3*2+1,
        ["regeneration_8"] = 8*4+1,
    }),
    on_place = pmb_food.eat({
        ["regeneration_3"] = 3*2+1,
        ["regeneration_8"] = 8*4+1,
    })
})
pmb_cooking.register_cooking({
    raw = "pmb_flora:pumpkin",
    cooked = "pmb_food:pumpkin_cooked",
    input_count = 1, -- optional or 1
    output_count = 1, -- optional or 1
    cook_time = 4,
    groups = {"cooker_boil"},
})



