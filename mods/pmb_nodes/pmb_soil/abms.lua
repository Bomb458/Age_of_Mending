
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
    interval = 10.0 * tmult,
    chance = 50,
    action = function(pos, node, node_type_replace)
        return pmb_soil.spread_from(pos, node.name, "dirt", "group:grass_can_grow")
    end
})

minetest.register_abm({
    nodenames = {n.grass},
    interval = 2,
    chance = 50,
    action = function(pos, node, active_object_count, active_object_count_wider)
        local abovenode = minetest.get_node(vector.offset(pos, 0, 1, 0))
        if (abovenode.name ~= "air") and minetest.get_item_group(abovenode.name, 'full_solid') > 0 then
            node.name = n.dirt
            minetest.set_node(pos, node)
        end
    end
})

minetest.register_abm({
    nodenames = {"group:slab"},
    interval = 30,
    chance = 30,
    action = function(pos, node, active_object_count, active_object_count_wider)
        local belownode = minetest.get_node(vector.offset(pos, 0, -1, 0))
        if belownode.name == "pmb_soil:dirt_with_grass" then
            belownode.name = "pmb_soil:dirt"
            minetest.set_node(pos, node)
        end
    end
})
