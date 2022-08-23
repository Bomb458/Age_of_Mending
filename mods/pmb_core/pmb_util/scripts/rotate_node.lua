

pmb_util.node_dirs = {
  [tostring(vector.new(1, 0, 0))] = 12 + 1,
  [tostring(vector.new(0, 0, -1))] = 8 + 2,
  [tostring(vector.new(0, 0, 1))] = 4 + 0,
  [tostring(vector.new(-1, 0, 0))] = 16 + 3,
  [tostring(vector.new(0, 1, 0))] = 0,
  [tostring(vector.new(0, -1, 0))] = 20,
}

function vector.get_biggest_horiz(v)
  if math.abs(v.y) > math.abs(v.x) and math.abs(v.y) > math.abs(v.z) then
    v.x = 0
    v.z = 0
  elseif math.abs(v.x) > math.abs(v.z) then
    v.z = 0
    v.y = 0
  else
    v.x = 0
    v.y = 0
  end
  return v
end

function pmb_util.rotate_and_place_from(position, placer, itemstack, pointed_thing, flags)
  flags = flags or {}
  flags.offset = flags.offset or 0

  local wield_name = minetest.get_node_or_nil(position).name

	local pos = pointed_thing.above

  local facedir2 = (minetest.dir_to_facedir(placer:get_look_dir()) + flags.offset) % 4

  minetest.log(facedir2)

  minetest.set_node(pos, {name = wield_name, param2 = facedir2})
end

function pmb_util.rotate_and_place_against(position, placer, itemstack, pointed_thing, flags)
  flags = flags or {}
  flags.offset = flags.offset or 0

  local wield_name = minetest.get_node_or_nil(position).name

  local facedir2 = 0

  local place_node = minetest.get_node(pointed_thing.under)
  if flags.copy_same_node and place_node and place_node.name == wield_name then
    facedir2 = place_node.param2

  else
    local norm = vector.subtract(pointed_thing.under, pointed_thing.above)

    local str = pmb_util.node_dirs[tostring(norm)]
    if str then
      facedir2 = str
    end
    if not flags.no_yaw and (str == 0 or str == 20) then
      facedir2 = facedir2 + 3 - (minetest.dir_to_facedir(placer:get_look_dir()) + flags.offset) % 4
    end
    minetest.log(tostring(norm))
  end


  minetest.set_node(position, {name = wield_name, param2 = facedir2})
end
