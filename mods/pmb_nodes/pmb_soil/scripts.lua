
pmb_soil.timercount = 0
function pmb_soil.timer_add(n)
    pmb_soil.timercount = pmb_soil.timercount + (n)
end

function pmb_soil.trigger_nearby_dirt(pos, group_growing_to)
    local nodes = minetest.find_nodes_in_area_under_air(
        vector.offset(pos, -1, -1, -1),
        vector.offset(pos,  1,  1,  1),
        {group_growing_to or "group:grass_can_grow"})
    for index, value in pairs(nodes) do
        if not minetest.get_node_timer(value):is_started() then
            minetest.get_node_timer(value):start(math.random()*pmb_soil.grass_grow_time)
            pmb_soil.timer_add(1)
        end
        break
    end
end

-- pmb_soil
function pmb_soil.spread_to(pos, cause, node_type_replace, group_growing_from)
    pmb_util.did_abm("grass spread")
    pmb_soil.timer_add(-1)
    if cause ~= "timer" then
        return
    end

    -- find a node of grass for example
    local n = minetest.find_node_near(pos, 2, {group_growing_from})
    if n == nil then return false end
    -- don't grow if it's dark / solid block or if it would suffocate anyway
    local light = minetest.get_node_light(vector.offset(pos, 0, 1, 0))
    if (light and light <= 1)
    or pmb_soil.check_for_grass_suffocate(pos, true) then
        return
    end
    -- get the nodes
    n = minetest.get_node(n)
    local fromname = string.split(n.name, ":")
    local fromdef = minetest.registered_nodes[n.name]
    local tonode = minetest.get_node(pos)
    local toname = string.split(tonode.name, ":")

    if (not toname[2]) or (not fromname[2]) then return end

    if fromdef and fromdef._full_block ~= nil then fromname[2] = string.split(fromdef._full_block, ":")[2] end
    local grassified = fromname[1]..":"..string.gsub(toname[2], node_type_replace, fromname[2])
    if not minetest.registered_nodes[grassified] then return end

    tonode.name = grassified
    minetest.set_node(pos, tonode)
end


local function stair_slab_suffocate(node)
    return (node.param2 <= 4
    and (minetest.get_item_group(node.name, "stair") > 0
      or minetest.get_item_group(node.name, "slab") > 0)) or false
end

function pmb_soil.check_for_grass_suffocate(pos, dont_set)
    pmb_util.did_abm("grass spread")
    local node = minetest.get_node(pos)
    local abovenode = minetest.get_node(vector.offset(pos, 0, 1, 0))
    if (abovenode.name ~= "air") and minetest.get_item_group(node.name, 'full_solid') > 0
    and (minetest.get_item_group(abovenode.name, 'full_solid') > 0)
    or stair_slab_suffocate(abovenode) then
        if not dont_set then
            node.name = "pmb_soil:dirt"
            minetest.set_node(pos, node)
        end
        return true
    end
    return false
end
