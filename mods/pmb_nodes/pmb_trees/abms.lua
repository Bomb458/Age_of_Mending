


minetest.register_abm({
  nodenames = {"group:leaf_decay"},
  neighbors = {'air'},
  interval = 5.0,
  chance = 500,
  action = function(pos, node, active_object_count, active_object_count_wider)
    pmb_util.did_abm("leaf decay")
		local n = minetest.find_node_near(pos, 3, {"group:wood_log"})
    if n then return false end
    minetest.dig_node(pos)
  end
})

local function is_air_above(pos, limit)
  local v = vector.copy(pos)
  for i=1, limit do
    v = vector.offset(v, 0, 1, 0)
    local node = minetest.get_node(v)
    if node.name ~= "air" then
      return false
    end
  end
  return true
end

minetest.register_abm({
  nodenames = {"group:sapling"},
  interval = 5.0,
  chance = 500,
  action = function(pos, node, active_object_count, active_object_count_wider)
    pmb_util.did_abm("sapling")
    if is_air_above(pos, 9) then
      local tree_type = minetest.registered_nodes[node.name]._tree_type
      pmb_trees.grow_tree.general(pos, node, tree_type)
    end
  end
})


