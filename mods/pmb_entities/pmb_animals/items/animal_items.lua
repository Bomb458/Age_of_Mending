local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("pmb_animals:animal_meat", {
	description = S("Animal Meat"),
	inventory_image = "pmb_animal_meat.png",
	groups = { item_animal_meat = 1, craftitem = 1, },
})
minetest.register_craftitem("pmb_animals:cooked_animal_meat", {
	description = S("Animal Meat"),
	inventory_image = "pmb_cooked_animal_meat.png",
	groups = { item_cooked_animal_meat = 1, craftitem = 1, },
	on_secondary_use = pmb_food.eat({
	  ["regeneration_3"] = 3*4+1,
	  ["regeneration_8"] = 8*4+1,
	}),
	on_place = pmb_food.eat({
	  ["regeneration_3"] = 3*4+1,
	  ["regeneration_8"] = 8*4+1,
	})
})
pmb_cooking.register_cooking({
  raw = "pmb_animals:animal_meat",
  cooked = "pmb_animals:cooked_animal_meat",
  input_count = 1,
  output_count = 1,
  cook_time = 4,
  groups = {"cooker_boil", "cooker_spit"},
})




minetest.register_craftitem("pmb_animals:wolf_fang", {
	description = S("Wolf Fang"),
	inventory_image = "pmb_wolf_fang.png",
	groups = { item_wolf_fang = 1, craftitem = 1, animal_product = 1, },
})

minetest.register_craftitem("pmb_animals:wolf_pelt", {
	description = S("Wolf Pelt"),
	inventory_image = "pmb_wolf_pelt.png",
	groups = { item_wolf_pelt = 1, craftitem = 1, animal_product = 1, },
})
