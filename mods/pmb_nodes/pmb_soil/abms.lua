
-- pmb_soil

local n = {
  dirt = 'pmb_soil:dirt',
  grass = 'pmb_soil:dirt_with_grass',
}
local tmult = 1 -- debug

minetest.register_abm({
  nodenames = {"group:spreads_to_dirt"},
  neighbors = {"group:grass_can_grow"},
  interval = 10.0 * tmult,
  chance = 50,
  action = function(pos, node, active_object_count, active_object_count_wider)

    local nodes = minetest.find_nodes_in_area_under_air(
      vector.offset(pos, -1, -1, -1),
      vector.offset(pos,  1,  1,  1),
      {"group:grass_can_grow"})
    local spread_pos = nil
    for index, value in pairs(nodes) do
      spread_pos = value
      break
    end
    if not spread_pos then
      return
    end

    local tonode = minetest.get_node(spread_pos)
    local toname = string.split(tonode.name, ":")

    local fromname = string.split(node.name, ":")
    if (not toname[2]) or (not fromname[2]) then return end

    local grassified = toname[1]..":"..string.gsub(toname[2], "dirt", fromname[2])
    if not minetest.registered_nodes[grassified] then
      minetest.log("Not a node: "..grassified)
    return end

    tonode.name = grassified

    minetest.set_node(spread_pos, tonode)
  end
})

minetest.register_abm({
  nodenames = {n.grass},
  interval = 10.0 * tmult,
  chance = 50,
  action = function(pos, node, active_object_count, active_object_count_wider)
    if minetest.get_item_group(minetest.get_node(vector.offset(pos, 0, 1, 0)).name, 'solid') ~= 0 then
      minetest.set_node(pos, {name = n.dirt})
    end
  end
})
