


minetest.register_node('pmb_cooking:pot', {
  description = 'A cast iron cooking pot',
  groups = { item_cooking_pot = 1, solid = 1, oddly_breakable_by_hand = 3, iron = 1, cooker = 1, },
	drawtype = "mesh",
	tiles = {"pmb_cooking_pot.png"},
	mesh = "pmb_cooking_pot.b3d",
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default()),
	collisionbox = {-6/16, -6/16, -6/16, 6/16, 6/16, 6/16},
})


function pmb_cooking.activate_fire_pit(pos, node, clicker, itemstack, pointed_thing)
  if node.name == "pmb_cooking:fire_pit" and minetest.get_item_group(clicker:get_wielded_item():get_name(), "wood") ~= 0 then
    node.name = "pmb_cooking:fire_pit_active"
    minetest.set_node(pos, node)
    itemstack:take_item()
  elseif node.name == "pmb_cooking:fire_pit_active" then
    node.name = "pmb_cooking:fire_pit"
    minetest.set_node(pos, node)
  end
end


minetest.register_node('pmb_cooking:fire_pit', {
  description = 'A pit for fires.',
  groups = { item_fire_pit = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, cooker = 1, },
	drawtype = "mesh",
	tiles = {"pmb_fire_pit.png",},
	mesh = "pmb_fire_pit.b3d",
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default_stone()),
	collisionbox = {-6/16, -6/16, -6/16, 6/16, 6/16, 6/16},
  on_rightclick = pmb_cooking.activate_fire_pit,
})

minetest.register_node('pmb_cooking:fire_pit_active', {
  description = 'A pit for fires. Wait how are you carrying around a burning fireplace in your pocket?',
  groups = { item_fire_pit = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, cooker = 1, },
	drawtype = "mesh",
	tiles = {
    "pmb_fire_pit.png",
    {
			name = "pmb_fire.png",
			animation = {
				type = "vertical_frames",
				aspect_w = 16,
				aspect_h = 16,
				length = 0.5,
			},
		},
    "pmb_fire_pit.png",},
	mesh = "pmb_fire_pit_active.b3d",
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default_stone()),
	collisionbox = {-6/16, -6/16, -6/16, 6/16, 6/16, 6/16},
  on_rightclick = pmb_cooking.activate_fire_pit,
})
