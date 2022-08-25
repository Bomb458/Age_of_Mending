

function pmb_cooking.activate_furnace(pos, node, clicker, itemstack, pointed_thing)
  local wielditem = clicker:get_wielded_item():get_name()

  if (minetest.get_item_group(wielditem, "wood") ~= 0
  or minetest.get_item_group(wielditem, "starts_fires") ~= 0) then
    if node.name == "pmb_cooking:furnace" then
      pmb_cooking.stop_node_sound(pos)
      pmb_cooking.do_node_sound(pos, node)
      node.name = "pmb_cooking:furnace_active"
      minetest.set_node(pos, node)
      pmb_node_update.update_node_propogate(pos, "interaction", clicker, 13)
    end

    local t = minetest.get_node_timer(pos)
    local fuel_time = minetest.get_item_group(wielditem, "fuel")
    if fuel_time == 0 then fuel_time = 5 end
    fuel_time = fuel_time + (t:get_timeout() - t:get_elapsed())

    t:stop()
    t:start(fuel_time)

    itemstack:take_item()
  elseif wielditem == "" and node.name == "pmb_cooking:furnace_active" then
    pmb_cooking.deactivate_furnace(pos, node)
  end
end

function pmb_cooking.deactivate_furnace(pos, node)
  node.name = "pmb_cooking:furnace"
  minetest.set_node(pos, node)
  pmb_cooking.stop_node_sound(pos)
  return false
end

local furnace_size = {
  type = "fixed",
  fixed = {-8/16, -8/16, -8/16, 8/16, 8/16, 8/16},}

minetest.register_node('pmb_cooking:furnace', {
  description = 'A pit for fires.',
  groups = { item_furnace = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, },
	drawtype = "mesh",
	tiles = {
    "pmb_furnace.png^[colorize:#222222:40", -- make the base not as glowy
    {
			name = "pmb_furnace_fire_off.png", -- this is the flame texture
			-- animation = {
			-- 	type = "vertical_frames",
			-- 	aspect_w = 16,
			-- 	aspect_h = 16,
			-- 	length = 0.5,
			-- },
		},},
	mesh = "pmb_furnace.b3d",
  sounds = (pmb_sounds and pmb_sounds.default_stone and pmb_sounds.default_stone()) or {},
  _custom_sounds = {
    passive = {
      name = "pmb_furnace_fire_cc0",
      max_hear_distance = 5,
      gain = 0.7,
    },
  },
	collision_box = furnace_size,
	selection_box = furnace_size,
  on_rightclick = pmb_cooking.activate_furnace,
  paramtype2 = "facedir",
  after_place_node = function(pos, placer, itemstack, pointed_thing)
    return pmb_util.rotate_and_place_from(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = false})
  end,
})

minetest.register_abm({
  nodenames = {'pmb_cooking:furnace_active'},
  interval = 1.0,
  chance = 1,
  action = function(pos)
    for i=0, 4 do
      minetest.add_particle({
        pos = vector.offset(pos, math.random()-0.5, math.random(), math.random()-0.5),
        velocity = vector.new(0,math.random(),0),
        expirationtime = math.random() * 4,
        size = math.random() * 8,
        collisiondetection = false,
        vertical = false,
        texture = "pmb_cooking_particle_finished_cooking.png^[colorize:#44444400:100",
        glow = 14,
      })
      minetest.add_particle({
        pos = vector.offset(pos, math.random()-0.5, math.random(), math.random()-0.5),
        velocity = vector.new(0,math.random()*3,0),
        expirationtime = math.random() * 1,
        size = math.random()+0.1,
        collisiondetection = false,
        vertical = false,
        texture = "pmb_cooking_particle_finished_cooking.png^[colorize:#ffee8855:200",
        glow = 14,
      })
    end
  end,
})


minetest.register_node('pmb_cooking:furnace_active', {
  description = 'A pit for fires. Wait how are you carrying around a burning fireplace in your pocket?',
  groups = { item_furnace = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, melter = 1, cooker_sound = 1, },
	drawtype = "mesh",
	tiles = {
    "pmb_furnace.png^[colorize:#222222:40", -- make the base not as glowy
    {
			name = "pmb_furnace_fire_on.png", -- this is the flame texture
			-- animation = {
			-- 	type = "vertical_frames",
			-- 	aspect_w = 16,
			-- 	aspect_h = 16,
			-- 	length = 0.5,
			-- },
		},},
  drop = "pmb_cooking:furnace",
	mesh = "pmb_furnace.b3d",
  light_source = 12,
  sounds = (pmb_sounds and pmb_sounds.default_stone and pmb_sounds.default_stone()) or {},
  _custom_sounds = {
    passive = {
      name = "pmb_furnace_fire_cc0",
      max_hear_distance = 5,
      gain = 0.7,
    },
  },
	collision_box = furnace_size,
	selection_box = furnace_size,
  paramtype2 = "facedir",
  after_place_node = function(pos, placer, itemstack, pointed_thing)
    return pmb_util.rotate_and_place_from(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = false})
  end,
  on_timer = function (pos, elapsed)
    local node = minetest.get_node(pos)
    return pmb_cooking.deactivate_furnace(pos, node)
  end,
  on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
    local new_stack = pmb_cooking.cook(itemstack, "cooker_roast")
    if new_stack ~= itemstack then
      return new_stack
    else
      pmb_cooking.activate_furnace(pos, node, clicker, itemstack, pointed_thing)
    end
  end,
  on_destruct = function(pos)
    pmb_cooking.stop_node_sound(pos)
  end
})




if true then
  local s = "pmb_stone:cobble"
  minetest.register_craft({
    output = "pmb_cooking:furnace",
    recipe = {
      {s,  s, s},
      {s, "", s},
      {s,  s, s},
    },
  })
end

