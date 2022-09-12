local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


minetest.register_craftitem("pmb_items:baked_potato", {
	description = S("Baked potato"),
	inventory_image = "pmb_baked_potato.png",
	groups = { item_baked_potato = 1, craftitem = 1, },
    on_secondary_use = minetest.item_eat(3),
})
pmb_cooking.register_cooking({
  raw = "pmb_flora:potato_seeds",
  cooked = "pmb_items:baked_potato",
  cook_time = 2,
  groups = {"cooker_crucible"},
})
