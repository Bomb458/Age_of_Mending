

function pmb_cooking.activate_fire_pit(pos, node, clicker, itemstack, pointed_thing)
  local wielditem = clicker:get_wielded_item():get_name()

  if (minetest.get_item_group(wielditem, "wood") ~= 0
  or minetest.get_item_group(wielditem, "starts_fires") ~= 0) then
    if node.name == "pmb_cooking:fire_pit" then
      pmb_cooking.stop_node_sound(pos)
      pmb_cooking.do_node_sound(pos, node)
      node.name = "pmb_cooking:fire_pit_active"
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
  elseif wielditem == "" and node.name == "pmb_cooking:fire_pit_active" then
    pmb_cooking.deactivate_fire_pit(pos, node)
  end
end

function pmb_cooking.deactivate_fire_pit(pos, node)
  node.name = "pmb_cooking:fire_pit"
  minetest.set_node(pos, node)
  pmb_cooking.stop_node_sound(pos)
  return false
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
  sounds = (pmb_sounds and pmb_sounds.default_stone and pmb_sounds.default_stone()) or {},
	collision_box = fire_pit_size,
	selection_box = fire_pit_size,
  on_rightclick = pmb_cooking.activate_fire_pit,
  _custom_sounds = {
    passive = {
      name = "pmb_fire_cc0",
      max_hear_distance = 5,
      gain = 0.3,
    },
  },
})

minetest.register_abm({
  nodenames = {'pmb_cooking:fire_pit_active'},
  interval = 1.0,
  chance = 1,
  action = function(pos)
    for i=0, 4 do
      minetest.add_particle({
        pos = vector.offset(pos, math.random()-0.5, math.random()-0.5, math.random()-0.5),
        velocity = vector.new(0,math.random(),0),
        expirationtime = math.random() * 4,
        size = math.random() * 8,
        collisiondetection = false,
        vertical = false,
        texture = "pmb_cooking_particle_finished_cooking.png^[colorize:#44444400:100",
        glow = 14,
      })
      minetest.add_particle({
        pos = vector.offset(pos, math.random()-0.5, math.random()-0.5, math.random()-0.5),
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


minetest.register_node('pmb_cooking:fire_pit_active', {
  description = 'A pit for fires. Wait how are you carrying around a burning fireplace in your pocket?',
  groups = { item_fire_pit = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1, cooker = 1, cooker_roast = 1, fire = 1, cooker_sound = 1, },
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
  sounds = (pmb_sounds and pmb_sounds.default_stone and pmb_sounds.default_stone()) or {},
  _custom_sounds = {
    passive = {
      name = "pmb_fire_cc0",
      max_hear_distance = 5,
      gain = 0.3,
    },
  },
	collision_box = fire_pit_size,
	selection_box = fire_pit_size,
  on_timer = function (pos, elapsed)
    local node = minetest.get_node(pos)
    return pmb_cooking.deactivate_fire_pit(pos, node)
  end,
  on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
    local new_stack = pmb_cooking.cook(itemstack, "cooker_roast")
    if new_stack ~= itemstack then
      return new_stack
    else
      pmb_cooking.activate_fire_pit(pos, node, clicker, itemstack, pointed_thing)
    end
  end,
  on_destruct = function(pos)
    pmb_cooking.stop_node_sound(pos)
  end
})


if true then
  local s = "pmb_stone:cobble"
  local w = "group:wood_log"
  minetest.register_craft({
    output = "pmb_cooking:fire_pit",
    recipe = {
      {s,  w, s},
      {s,  s, s},
    },
  })
end
