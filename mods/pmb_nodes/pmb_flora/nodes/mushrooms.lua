


local mushroom_box = {
  type = "fixed",
  fixed = {
    -2/16, -8/16, -2/16,
    2/16, 4/16, 2/16,
  }
}


minetest.register_node('pmb_flora:mushroom_brown', {
  description = "Brown mushroom",
  drawtype = "plantlike",
  walkable = false,
	waving = 1,
  paramtype = "light",
	inventory_image = "pmb_mushroom_brown.png",
	wield_image = "pmb_mushroom_brown.png",
	is_ground_content = true,
  sunlight_propagates = true,
  selection_box = mushroom_box,
  groups = { attached_node = 1, item_mushroom_brown = 1, dig_immediate = 3, flora = 1, },
  tiles = {"pmb_mushroom_brown.png"},
  sounds = pmb_sounds.default_plant(),
  on_place = function(itemstack, placer, pointed_thing)
    return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
  end,
})

minetest.register_node('pmb_flora:mushroom_red', {
  description = "Brown mushroom",
  drawtype = "plantlike",
	waving = 1,
  paramtype = "light",
	inventory_image = "pmb_mushroom_red.png",
	wield_image = "pmb_mushroom_red.png",
	walkable = false,
	is_ground_content = true,
  sunlight_propagates = true,
  selection_box = mushroom_box,
  groups = { attached_node = 1, item_mushroom_red = 1, dig_immediate = 3, flora = 1, },
  tiles = {"pmb_mushroom_red.png"},
  sounds = pmb_sounds.default_plant(),
  on_place = function(itemstack, placer, pointed_thing)
    return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
  end,
})

minetest.register_node('pmb_flora:mushroom_white', {
  description = "Brown mushroom",
  drawtype = "plantlike",
	waving = 1,
  paramtype = "light",
	inventory_image = "pmb_mushroom_white.png",
	wield_image = "pmb_mushroom_white.png",
	walkable = false,
	is_ground_content = true,
  sunlight_propagates = true,
  selection_box = mushroom_box,
  groups = { attached_node = 1, item_mushroom_red = 1, dig_immediate = 3, flora = 1, },
  tiles = {"pmb_mushroom_white.png"},
  sounds = pmb_sounds.default_plant(),
  on_place = function(itemstack, placer, pointed_thing)
    return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
  end,
})
