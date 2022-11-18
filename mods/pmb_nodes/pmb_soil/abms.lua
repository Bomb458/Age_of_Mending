

minetest.register_abm({
    nodenames = {"group:slab", "group:stair"},
    interval = 30,
    chance = 50,
    action = function(pos, node, active_object_count, active_object_count_wider)
        pmb_util.did_abm("grass spread")
        if node.param2 > 4 then return end
        local belownode = minetest.get_node(vector.offset(pos, 0, -1, 0))
        if minetest.get_item_group(belownode.name, "spreads_to_dirt") > 0 then
            belownode.name = "pmb_soil:dirt"
            minetest.set_node(pos, belownode)
        end
    end
})

minetest.register_abm({
    nodenames = {"group:grass_can_grow"},
    interval = 60,
    chance = 100,
    action = function(pos, node, active_object_count, active_object_count_wider)
        pmb_soil.trigger_nearby_dirt(pos, "group:grass_can_grow")
        return false
    end
})
