

function pmb_soil.check_for_grass_suffocate(pos)
    pmb_util.did_abm("grass spread")
    local node = minetest.get_node(pos)
    local abovenode = minetest.get_node(vector.offset(pos, 0, 1, 0))
    if (abovenode.name ~= "air") and minetest.get_item_group(abovenode.name, 'full_solid') > 0 then
        node.name = "pmb_soil:dirt"
        minetest.set_node(pos, node)
        return true
    end
    minetest.get_node_timer(pos):stop()
    return false
end
