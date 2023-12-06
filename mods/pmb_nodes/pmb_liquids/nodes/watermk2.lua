local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)





pmb_liquids.dynamic = {}
pmb_liquids.dynamic.renewable_level_threshold = 60


local adjacent = {
    vector.new( 0,  1,  0),
    vector.new( 0, -1,  0),
    vector.new( 1,  0,  0),
    vector.new(-1,  0,  0),
    vector.new( 0,  0,  1),
    vector.new( 0,  0, -1),
}

--[[
water node (leveled)
  on node update
    --> if floodable below, move to that pos
    --> if water below, merge if space for this
    --> if below is solid instead, pick <= two directions horizontally and split
    --> if level == 1, destroy
    --> if two water nodes at >= (max level * 0.7 or something) are adjacent, make max level
]]


local accrue_count = 0
local function accrue()
    accrue_count = accrue_count+ 1
end
do
local t = 0
minetest.register_globalstep(function(dtime)
    t = t + dtime
    if t < 1 then return end t = t - 1
    minetest.log(minetest.colorize("#f0f", accrue_count))
    accrue_count = 0
end)
end


function pmb_liquids.dynamic.get_adjacent_nodes(pos, start, group)
    local nodes = {}
    local nomatch = {}
    for i = start, #adjacent do
        accrue()
        local p = pos + adjacent[i]
        local node = minetest.get_node(p)
        if (not group) or minetest.get_item_group(node.name, group) > 0 then
            nodes[#nodes+1] = {
                node = node,
                pos = p,
                ndef = minetest.registered_nodes[node.name]
            }
        else
            nomatch[#nomatch+1] = {
                node = node,
                pos = p,
                ndef = minetest.registered_nodes[node.name]
            }
        end
    end
    return nodes, nomatch
end


local update_freq = 0.1
local function start_timer_at(pos)
    local nt = minetest.get_node_timer(pos)
    nt:start(1)
    nt:set(10, 10 - update_freq - math.random() * 0.1)
end

local function trigger_adjacent(pos)
    for i, o in ipairs(adjacent) do
        -- accrue()
        local p = pos + o
        local nt = minetest.get_node_timer(p)
        if not nt:is_started() then
            start_timer_at(p)
        end
    end
end

function pmb_liquids.dynamic.flow_to(from_pos, to_pos, ratio, set_node, do_avg, add)
    local fnode = minetest.get_node(from_pos)
    if set_node then
        minetest.set_node(to_pos, {name=fnode.name, param2=0})
        minetest.set_node_level(to_pos, 0)
    end
    local to_level = minetest.get_node_level(to_pos)
    local from_level = minetest.get_node_level(from_pos)

    local max = do_avg and ((to_level + from_level) / 2) or 64
    local to_add = math.min(from_level * ratio, (max - to_level))
    local to_set = math.floor(to_level + to_add + (add or 0))
    local remainder = math.floor(from_level - to_add + (add or 0))

    if to_set > 0 then
        minetest.set_node_level(to_pos, to_set)
    else
        minetest.set_node(to_pos, {name="air"})
        trigger_adjacent(to_pos)
        start_timer_at(to_pos)
    end

    if remainder <= 2 then
        minetest.set_node(from_pos, {name="air"})
        return 0
    end

    minetest.set_node_level(from_pos, remainder)
    trigger_adjacent(from_pos)

    return remainder
end

function pmb_liquids.dynamic.make_level(from_pos, to_pos, add)
    local fnode = minetest.get_node(from_pos)

    local to_level = minetest.get_node_level(to_pos)
    local from_level = minetest.get_node_level(from_pos)

    local avg = ((to_level + from_level) / 2) + (add or 0)

    minetest.set_node_level(to_pos, math.floor(avg))
    minetest.set_node_level(from_pos, math.floor(avg))

    return avg
end

-- on_timer:
function pmb_liquids.dynamic.test_flow(pos)
    -- get info about this node
    local node = minetest.get_node(pos)
    local ndef = minetest.registered_nodes[node.name]
    local liquid_group = ndef._liquid_group
    if not liquid_group then return false end
    accrue()

    local bpos = vector.offset(pos, 0, -1, 0)
    local bnode = minetest.get_node(bpos)
    -- accrue()

    --> if water below, merge if space for this
    if minetest.get_item_group(bnode.name, liquid_group) > 0
    and minetest.get_node_level(bpos) < 64 then
        local remain = pmb_liquids.dynamic.flow_to(pos, bpos, 1, false)
        -- minetest.log("flowing down to merge with existing water")
        return true
    end

    --> if level < some level, destroy to prevent too much spread
    local my_level = minetest.get_node_level(pos)
    if my_level <= 2 then
        minetest.set_node(pos, {name="air"})
        -- minetest.log(minetest.colorize("#ff9", "level too low, removing"))
        return false -- stop timer
    end

    --> if floodable below, move to that pos
    local bdef = minetest.registered_nodes[bnode.name]
    if bdef.floodable then
        pmb_liquids.dynamic.flow_to(pos, bpos, 1, true, false, -4)
        -- minetest.log("flowing down to empty slot")
        return true
    end

    -- most expensive last
    --> if two water nodes at >= (max level * 0.7 or something) are adjacent, make max level
    local match, nomatch = pmb_liquids.dynamic.get_adjacent_nodes(pos, 3, liquid_group)
    local hits = 0

    --> if below is solid instead, pick <= two directions horizontally and split
    for i = math.random(#nomatch), #nomatch do
        local m = nomatch[i % #nomatch + 1]
        if m and m.ndef.floodable then
            my_level = pmb_liquids.dynamic.flow_to(pos, m.pos, 0.4, true, false, -math.random(0,1))
            hits = hits + 1
            break
        end
    end
    if hits > 0 then
        -- minetest.log("flowed to nearby " .. hits .. " times")
        return true
    end

    hits = 0
    local is_renewable = false
    if #match >= 1 and my_level < 64 and my_level > pmb_liquids.dynamic.renewable_level_threshold * 0.8 then
        for i, m in ipairs(match) do
            if m.node.param2 > pmb_liquids.dynamic.renewable_level_threshold then
                hits = hits + 1
                if hits >= 2 then break end
            end
        end
        -- make renewable
        if (hits >= 2) then
            minetest.set_node_level(pos, 64)
            is_renewable = false
            minetest.log(minetest.colorize("#f0f", "renewable triggered"))
            return true
        end
    end

    if is_renewable then return false end

    hits = 0
    my_level = minetest.get_node_level(pos)
    for i, m in ipairs(match) do
        if m.node.param2 < my_level then
            -- my_level = pmb_liquids.dynamic.make_level(pos, m.pos, 0)
            my_level = pmb_liquids.dynamic.flow_to(pos, m.pos, 0.4, false, true, math.random(0,1)/2)
            hits = hits + 1
        end
    end
    if hits > 0 then return true end

    -- if no update this tick, stop timer
    -- minetest.log("no update found")
    return false
end


minetest.register_node("pmb_liquids:water_dyn", {
    description = S("Water Source"),
    groups = {
        nature = 1, liquid = 1, dynamic_water = 1,
    },
    drawtype = "nodebox",
    -- waving = 3,

    tiles = {
        {
            name = "pmb_liquids_water_animated.png",
            backface_culling = true,
            animation = {
                type="vertical_frames",
                aspect_w = 16,
                aspect_h = 16,
                length = 2.0
            },
        },
    },
    node_box = {
        type = "leveled",
        fixed = {
            {
            -0.5, -0.5, -0.5,
             0.5,  0.5,  0.5
            },
        }
    },
    use_texture_alpha = "blend",
    paramtype = "light",
    paramtype2 = "leveled",
    leveled = 0,
    leveled_max = 64,

    walkable = false,
    is_ground_content = false,
    liquid_move_physics = true,
    move_resistance = 1,
    drowning = pmb_liquids.drowning,
    pointable = false,
    diggable = false,
    buildable_to = true,
    liquid_viscosity = 0,
    post_effect_color = {a=200, r=0x23, g=0x3E, b=0x6C},
    on_timer = function(pos)
        if pmb_liquids.dynamic.test_flow(pos) then
            start_timer_at(pos)
        end
    end,
    on_construct = function(pos)
        minetest.set_node_level(pos, 63)
        start_timer_at(pos)
    end,
    _on_node_update = function(pos, cause, user, count, payload)
        start_timer_at(pos)
    end,
    _liquid_group = "dynamic_water",
    _liquid_type = "water",
})


