
function pmb_util.only_place_above(itemstack, placer, pointed_thing, groups)
  local on_node = minetest.get_node(vector.offset(pointed_thing.above, 0, -1, 0))
  for _, group in pairs(groups) do
    if minetest.get_item_group(on_node.name, group) ~= 0 then
      return minetest.item_place(itemstack, placer, pointed_thing)
    end
  end
  return itemstack
end

function pmb_util.has_pointable_node_at(pos)
  local ray = minetest.raycast(pos, pos, false, false)
  for pointed_thing in ray do
      if pointed_thing.type == "node" then
          return false
      end
  end
  return true
end

function pmb_util.is_pointable_node_above(pos)
  local p = vector.offset(pos, 0, 0.51, 0)
  if pmb_util.has_pointable_node_at(p) then
      minetest.dig_node(pos)
  end
end
