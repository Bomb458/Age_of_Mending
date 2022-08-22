


minetest.register_abm({
  nodenames = {"group:leaf_decay"},
  neighbors = {'air'},
  interval = 10.0,
  chance = 10,
  action = function(pos, node, active_object_count, active_object_count_wider)
		local n = minetest.find_node_near(pos, 3, {"group:wood_log"})
    if n then return false end
    minetest.dig_node(pos)
  end
})

