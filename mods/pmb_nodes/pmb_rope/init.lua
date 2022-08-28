
local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_rope = {}


-- make sure the rope isn't floating
function pmb_rope.rope_update(pos, cause, user, count, payload)
  local node = minetest.get_node(pos)
  local above = minetest.get_node(vector.offset(pos, 0, 1, 0))
  if above and minetest.get_item_group(above.name, "rope") == 0
  and minetest.get_item_group(above.name, "solid") == 0 then
    minetest.dig_node(pos)
  end
end


-- go down from the place position and find the first node you can place at, then place there and take an item
function pmb_rope.rope_extend(itemstack, placer, pos)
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


function pmb_rope.rope_place(itemstack, placer, pointed_thing)
  local above = minetest.get_node(vector.offset(pointed_thing.above, 0, 1, 0))
  local node = minetest.get_node(pointed_thing.under)
  -- try to place more rope on the existing rope
  if minetest.get_item_group(node.name, "rope") ~= 0 then
    return pmb_rope.rope_extend(itemstack, placer, pointed_thing.under)
  -- otherwise, if it can't be placed here, don't
  elseif above and minetest.get_item_group(above.name, "rope") == 0
  and minetest.get_item_group(above.name, "solid") == 0 then
    return itemstack
  -- and then just place it if it can be placed here (see above)
  else
    return minetest.item_place(itemstack, placer, pointed_thing)
  end
end


function pmb_rope.on_use(itemstack, user, pointed_thing)
  local ctrl = (user:is_player() and player_info[user:get_player_name()])
  ctrl = ctrl.ctrl
  if ctrl.aux1 and ctrl.sneak then
    if itemstack:get_count() >= 8 then
      local inv = user:get_inventory()
      itemstack:take_item(8)
      local ret = inv:add_item("main", ItemStack({name="pmb_rope:rope_coil", count=1}))
      if ret:get_count() > 0 then
        minetest.add_item(user:get_pos(), ret)
      end
    end
  end
  return itemstack
end


minetest.register_node('pmb_rope:rope', {
  description = S('Rope'),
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
  _on_node_update = pmb_rope.rope_update,
  on_place = pmb_rope.rope_place,
  on_secondary_use = pmb_rope.on_use,
})


local anchor_box = {
  type = "fixed",
  fixed = {
    -2/16, -8/16, -2/16, 2/16, -4/16, 8/16,
  }
}

minetest.register_node('pmb_rope:rope_anchor', {
  description = S('Rope'),
  groups = { item_rope_anchor = 1, solid = 0, snappy = 3, oddly_breakable_by_hand = 1, rope = 1 },
  tiles = { 'pmb_rope_anchor.png' },
  drawtype = "nodebox",
  node_box = anchor_box,
  selection_box = anchor_box,
  drop = "",
  paramtype2 = "facedir",
  -- place_param2 = 0,
  collision_box = {0, 0, 0, 0, 0, 0},
  walkable = false,
  floodable = true,
  sunlight_propagates = true,
  paramtype = "light",
  use_texture_alpha = "clip",
  sounds = pmb_sounds.default_stone(),
  -- climbable = true,
  on_construct = function (pos)
    pmb_util.rotate_to_any_walkable(pos)
  end,
  _on_node_update = function(pos, cause, user, count, payload)
    if pmb_util.has_adjacent(pos, "solid") == 0
    or pmb_util.has_adjacent(pos, "rope") == 0 then
      minetest.dig_node(pos)
    end
  end,
  on_place = function(itemstack, placer, pointed_thing)
    minetest.rotate_and_place(itemstack, placer, pointed_thing)
  end,
})




minetest.register_craft({
  output = "pmb_rope:rope 3",
  recipe = {
    {"pmb_items:plant_fibre"},
    {"pmb_items:plant_fibre"},
    {"pmb_items:plant_fibre"},
  }
})




dofile(mod_path .. DIR_DELIM .. "rope_coil.lua")
