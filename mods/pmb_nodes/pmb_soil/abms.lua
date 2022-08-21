
-- pmb_soil

local n = {
  dirt = 'pmb_soil:dirt',
  grass = 'pmb_soil:dirt_with_grass',
}
local tmult = 0.1 -- debug

minetest.register_abm({
  nodenames = {n.dirt},
  neighbors = {n.grass},
  interval = 10.0 * tmult,
  chance = 50,
  action = function(pos, node, active_object_count, active_object_count_wider)
    if minetest.get_item_group(minetest.get_node(vector.offset(pos, 0, 1, 0)).name, 'solid') == 0 then
      minetest.set_node(pos, {name = n.grass})
    end
  end
})

minetest.register_abm({
  nodenames = {n.grass},
  neighbors = {'group:solid'},
  interval = 10.0 * tmult,
  chance = 50,
  action = function(pos, node, active_object_count, active_object_count_wider)
    if minetest.get_item_group(minetest.get_node(vector.offset(pos, 0, 1, 0)).name, 'solid') ~= 0 then
      minetest.set_node(pos, {name = n.dirt})
    end
  end
})
