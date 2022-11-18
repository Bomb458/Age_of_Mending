
-- pmb_soil

local n = {
    dirt = 'pmb_soil:dirt',
    grass = 'pmb_soil:dirt_with_grass',
}
local tmult = 1 -- debug

function pmb_soil.spread_from(pos, node_name, node_type_replace, group)
    local nodes = minetest.find_nodes_in_area_under_air(
        vector.offset(pos, -1, -1, -1),
        vector.offset(pos,  1,  1,  1),
        {group})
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

    local fromname = string.split(node_name, ":")
    if (not toname[2]) or (not fromname[2]) then return end

    local grassified = toname[1]..":"..string.gsub(toname[2], node_type_replace, fromname[2])
    if not minetest.registered_nodes[grassified] then return end

    tonode.name = grassified

    minetest.set_node(spread_pos, tonode)
end

minetest.register_abm({
    nodenames = {"group:spreads_to_dirt"},
    neighbors = {"group:grass_can_grow"},
    interval = 10.0,
    chance = 200,
    action = function(pos, node, node_type_replace)
        pmb_util.did_abm("grass spread")
        return pmb_soil.spread_from(pos, node.name, "dirt", "group:grass_can_grow")
    end
})

minetest.register_abm({
    nodenames = {n.grass},
    interval = 10,
    chance = 1000,
    action = pmb_soil.check_for_grass_suffocate
})

minetest.register_abm({
    nodenames = {"group:slab"},
    interval = 30,
    chance = 50,
    action = function(pos, node, active_object_count, active_object_count_wider)
        pmb_util.did_abm("grass spread")
        if node.param2 > 4 then return end
        local belownode = minetest.get_node(vector.offset(pos, 0, -1, 0))
        if minetest.get_item_group(belownode.name, "spreads_to_dirt") > 0 then
            belownode.name = "pmb_soil:dirt"
            minetest.set_node(pos, node)
        end
    end
})
