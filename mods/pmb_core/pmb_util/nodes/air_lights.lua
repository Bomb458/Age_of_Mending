

local delme = function(p)
    local node = minetest.get_node(p)
    if minetest.get_item_group(node.name, "pmb_util_transient_light") > 0 then
        minetest.set_node(p, {name = "air"})
    end
end

for i = 1, 14 do
    minetest.register_node("pmb_util:light_node_"..i, {
        description = "Light",
        groups = { pmb_util_transient_light = i, },
        paramtype = 'light',
        drawtype = "airlike",
        floodable = true,
        pointable = false,
        walkable = false,
        buildable_to = true,
        drop = "",
        light_source = i,
        on_timer = delme,
    })
end

minetest.register_abm({
    nodenames = {"group:pmb_util_transient_light"},
    interval = 1.0,
    chance = 1,
    action = function(pos, node, active_object_count, active_object_count_wider)
        if not minetest.get_node_timer(pos).is_started then
            minetest.get_node_timer(pos):start(1)
        end
    end
})
