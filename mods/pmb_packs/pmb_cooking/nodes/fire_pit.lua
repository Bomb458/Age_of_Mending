

function pmb_cooking.activate_fire_pit(pos, node, clicker, itemstack, pointed_thing)
  local wielditem = clicker:get_wielded_item():get_name()
  if node.name == "pmb_cooking:fire_pit"
  and (minetest.get_item_group(wielditem, "wood") ~= 0
  or minetest.get_item_group(wielditem, "starts_fires") ~= 0) then
    node.name = "pmb_cooking:fire_pit_active"
    minetest.set_node(pos, node)
    itemstack:take_item()
    pmb_cooking.stop_fire_sound(pos, node)
    pmb_cooking.do_fire_sound(pos, node)
  elseif wielditem == "" and node.name == "pmb_cooking:fire_pit_active" then
    node.name = "pmb_cooking:fire_pit"
    minetest.set_node(pos, node)
    pmb_cooking.stop_fire_sound(pos, node)
  end
end

local fire_pit_size = {
  type = "fixed",
  fixed = {-8/16, -8/16, -8/16, 8/16, 0, 8/16},}

minetest.register_node('pmb_cooking:fire_pit', {
  description = 'A pit for fires.',
  groups = { item_fire_pit = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, },
	drawtype = "mesh",
	tiles = {"pmb_fire_pit.png",},
	mesh = "pmb_fire_pit.b3d",
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default_stone()),
	collision_box = fire_pit_size,
	selection_box = fire_pit_size,
  on_rightclick = pmb_cooking.activate_fire_pit,
})

minetest.register_node('pmb_cooking:fire_pit_active', {
  description = 'A pit for fires. Wait how are you carrying around a burning fireplace in your pocket?',
  groups = { item_fire_pit = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, cooker = 1, cooker_roast = 1, fire = 1 },
	drawtype = "mesh",
	tiles = {
    "pmb_fire_pit.png^[colorize:#222222:40", -- make the base not as glowy
    {
			name = "pmb_fire.png", -- this is the flame texture
			animation = {
				type = "vertical_frames",
				aspect_w = 16,
				aspect_h = 16,
				length = 0.5,
			},
		},
    "pmb_fire_pit.png",}, -- this is the wood texture
  drop = "pmb_cooking:fire_pit",
	mesh = "pmb_fire_pit_active.b3d",
  light_source = 12,
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default_stone()),
	collision_box = fire_pit_size,
	selection_box = fire_pit_size,
  on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
    local new_stack = pmb_cooking.cook(itemstack, "cooker_roast")
    if new_stack ~= itemstack then
      return new_stack
    else
      pmb_cooking.activate_fire_pit(pos, node, clicker, itemstack, pointed_thing)
    end
  end,
})
