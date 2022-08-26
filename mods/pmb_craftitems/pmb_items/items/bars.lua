local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


local bar_cook_time = 3

minetest.register_craftitem("pmb_items:iron_bar", {
	description = S("An iron bar"),
	inventory_image = "pmb_iron_bar.png",
	groups = { item_iron_bar = 1, craftitem = 1, iron = 1, iron_bar = 1, },
})
pmb_cooking.register_cooking({
  raw = "pmb_items:iron_nugget",
  cooked = "pmb_items:iron_bar",
  cook_time = bar_cook_time,
  groups = {"cooker_crucible"},
})




minetest.register_craftitem("pmb_items:tin_bar", {
	description = S("A tin bar"),
	inventory_image = "pmb_tin_bar.png",
	groups = { item_tin_bar = 1, craftitem = 1, tin = 1, tin_bar = 1, },
})
pmb_cooking.register_cooking({
  raw = "pmb_items:tin_nugget",
  cooked = "pmb_items:tin_bar",
  cook_time = bar_cook_time,
  groups = {"cooker_crucible"},
})




minetest.register_craftitem("pmb_items:copper_bar", {
	description = S("A copper bar"),
	inventory_image = "pmb_copper_bar.png",
	groups = { item_copper_bar = 1, craftitem = 1, copper = 1, copper_bar = 1, },
})
pmb_cooking.register_cooking({
  raw = "pmb_items:copper_nugget",
  cooked = "pmb_items:copper_bar",
  cook_time = bar_cook_time,
  groups = {"cooker_crucible"},
})



