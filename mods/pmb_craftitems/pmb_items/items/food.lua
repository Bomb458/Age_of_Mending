local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


minetest.register_craftitem("pmb_items:baked_potato", {
	description = S("Baked potato"),
	inventory_image = "pmb_baked_potato.png",
	groups = { item_baked_potato = 1, craftitem = 1, },
  on_secondary_use = pmb_food.eat({
    ["regeneration_3"] = 9+1,
	  ["regeneration_8"] = 8*4+1,
  }),
  on_place = pmb_food.eat({
    ["regeneration_3"] = 9+1,
	  ["regeneration_8"] = 8*4+1,
  })
})
pmb_cooking.register_cooking({
  raw = "pmb_flora:potato_seeds",
  cooked = "pmb_items:baked_potato",
  input_count = 1, -- optional or 1
  output_count = 1, -- optional or 1
  cook_time = 2,
  groups = {"cooker_boil"},
})

minetest.register_craftitem("pmb_items:wooden_bowl", {
	description = S("Wooden Bowl"),
	inventory_image = "wooden_bowl.png",
	groups = { item_wooden_bowl = 1, craftitem = 1, bowl = 1, },
})
minetest.register_craft({
  output = "pmb_items:wooden_bowl 3",
  recipe = {
    {"group:planks", "", "group:planks"},
    {"", "group:planks", ""},
  },
})

------------------------
---------soups----------
------------------------
minetest.register_craftitem("pmb_items:wooden_bowl_mushroom_soup", {
	description = S("Mushroom Soup"),
	inventory_image = "wooden_bowl_mushroom_soup.png",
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
  output = "pmb_items:wooden_bowl_mushroom_soup",
  type = "shapeless",
  recipe = { "pmb_items:wooden_bowl", "group:mushroom", "group:mushroom"
  },
})
