




-- make sure the rope isn't floating
local function rope_update(pos, cause, user, count, payload)
  local node = minetest.get_node(pos)
  local above = minetest.get_node(vector.offset(pos, 0, 1, 0))
  if above and minetest.get_item_group(above.name, "rope") == 0
  and minetest.get_item_group(above.name, "solid") == 0 then
    minetest.dig_node(pos)
  end
end

-- go down from the place position and find the first node you can place at, then place there and take an item
local function rope_extend(itemstack, placer, pointed_thing)
  local pos = pointed_thing.under
  for i=0, 64 do
    local p = vector.offset(pos, 0, -i, 0)
    local node = minetest.get_node(p)
    if node.name == "air" or minetest.registered_nodes[node.name].buildable_to then
      minetest.log("blah "..i)
      minetest.dig_node(p)
      minetest.set_node(p, {name = itemstack:get_name()})
      itemstack:take_item()
      return itemstack
    end
  end
  return itemstack
end


local function rope_place(itemstack, placer, pointed_thing)

  local above = minetest.get_node(vector.offset(pointed_thing.above, 0, 1, 0))


  local node = minetest.get_node(pointed_thing.under)
  if minetest.get_item_group(node.name, "rope") ~= 0 then
    return rope_extend(itemstack, placer, pointed_thing)
  elseif above and minetest.get_item_group(above.name, "rope") == 0
  and minetest.get_item_group(above.name, "solid") == 0 then
    return itemstack
  else
    return minetest.item_place(itemstack, placer, pointed_thing)
  end
  return itemstack
end

minetest.register_node('pmb_rope:rope', {
  description = 'Lapis lazuli ore',
  groups = { item_rope = 1, solid = 0, snappy = 3, oddly_breakable_by_hand = 1, rope = 1 },
  tiles = { 'pmb_rope.png' },
  drawtype = "plantlike",
  collision_box = {0, 0, 0, 0, 0, 0},
  walkable = false,
  floodable = true,
  sunlight_propagates = true,
  paramtype = "light",
  use_texture_alpha = "clip",
  selection_box = {
    type = "fixed",
    fixed = {
      -4/16, -8/16, -4/16,
       4/16,  8/16,  4/16,
    }
  },
  sounds = pmb_sounds.default_snow(),
  climbable = true,
  _on_node_update = rope_update,
  on_place = rope_place,
})




minetest.register_craft({
  output = "pmb_rope:rope 3",
  recipe = {
    {"pmb_items:plant_fibre"},
    {"pmb_items:plant_fibre"},
    {"pmb_items:plant_fibre"},
  }
})


