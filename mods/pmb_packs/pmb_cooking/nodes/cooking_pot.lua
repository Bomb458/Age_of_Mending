
local pot_size = {
  type = "fixed",
  fixed = {-4/16, -8/16, -4/16, 4/16, 8/16, 4/16},}

minetest.register_node('pmb_cooking:pot', {
  description = 'A cast iron cooking pot',
  groups = { item_cooking_pot = 1, solid = 1, oddly_breakable_by_hand = 3, iron = 1, cooker = 1, cooker_boil = 1 },
	drawtype = "mesh",
  paramtype2 = "facedir",
	tiles = {"pmb_cooking_pot.png"},
	mesh = "pmb_cooking_pot.b3d",
  sounds = (pmb_sounds_library.default and pmb_sounds_library.default()),
	collision_box = pot_size,
	selection_box = pot_size,
  on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
    local below = minetest.get_node(vector.offset(pos, 0, -1, 0))
    if minetest.get_item_group(below.name, "fire") ~= 0 then
      return pmb_cooking.cook(itemstack, "cooker_boil")
    else
      return itemstack
    end
  end,
  after_place_node = function(pos, placer, itemstack, pointed_thing)
    pmb_util.rotate_and_place_from(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = false})
  end,
})
