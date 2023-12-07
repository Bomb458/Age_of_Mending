local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)





pmb_liquids.dynamic = {}
pmb_liquids.dynamic.renewable_level_threshold = 56 -- level at which nodes will just snap to full nodes (64)
pmb_liquids.dynamic.update_freq = 1 -- approx updates per node per second
pmb_liquids.dynamic.min_destroy_threshold = 6 -- nodes below level will destroy
local this = pmb_liquids.dynamic


local function debug_particle(pos, color, time)
    do return end -- for debug purposes
    minetest.add_particle({
        size = 1,
        pos = pos + vector.new(0, math.random(), 0),
        texture = "white.png^[colorize:"..color..":255",
        velocity = vector.new(0, math.random(), 0),
        expirationtime = time or 0.2,
        glow = 14,
    })
end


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



-- debug for measuring CPU time used by the whole ssytem
local accrue_count = 0
local function accrue(n)
    accrue_count = accrue_count + (n)
end

-- do
-- local t = 0
-- minetest.register_globalstep(function(dtime)
--     t = t + dtime
--     if t < 1 then return end t = t - 1
--     minetest.log(minetest.colorize("#f0f", accrue_count))
--     accrue_count = 0
-- end)
-- end


-- uses the shared table w to get the node to the left, right etc based on i which is pos in the [adjacent] table
function pmb_liquids.dynamic.get_adj(w, i)
    -- already has this node
    if w.nodes[i] then return end
    -- get data on this node
    local p = w.pos + adjacent[i]
    local node = minetest.get_node(p)
    w.nodes[i] = {
        node = node,
        pos = p,
        can_mix = (not w.group) or minetest.get_item_group(node.name, w.group) > 0,
        ndef = minetest.registered_nodes[node.name],
    }
end

-- returns the index of the node it gets
local function get_random_adjacent(w)
    local len = #w.nodes - 2
    local k = math.random(0, len)
    for i = 1, len do
        local g = (i + k) % len + 3
        if not w.nodes[g] then
            pmb_liquids.dynamic.get_adj(w, g)
            return g
        end
    end
end

-- returns the 
local function get_timer_interval(mult)
    return math.random() * 0.9 * this.update_freq * (mult or 1)
end

local function start_timer_at(pos, mult, add)
    local nt = minetest.get_node_timer(pos)
    nt:start(1)
    nt:set(10, 10 - get_timer_interval(mult) - (add or 0))
end

local function trigger_adjacent(pos, mult, add)
    if (not mult) then
        mult = minetest.registered_nodes[minetest.get_node(pos).name]._liquid_viscosity or 1
    end
    for i, o in ipairs(adjacent) do
        local p = pos + o
        local nt = minetest.get_node_timer(p)
        if not nt:is_started() then
            nt:start(1)
            nt:set(10, 10 - get_timer_interval(mult) - (add or 0))
        end
    end
end

function pmb_liquids.dynamic.flow_to(w, i, ratio, set_node, do_avg, add)
    if not w.nodes[i] then return w.node.param2 end
    local to_level = w.nodes[i].node.param2
    local from_level = w.node.param2

    local max = do_avg and ((to_level + from_level) / 2) or 64
    local to_add = math.min(from_level * ratio, (max - to_level))
    local to_set = math.floor(to_level + to_add + (add or 0))
    local remainder = math.floor(from_level - to_add + (add or 0))

    w.nodes[i].param2 = to_set

    if set_node and to_set > 0 then
        minetest.set_node(w.nodes[i].pos, {name=w.node.name, param2=to_set})
    elseif to_set <= 0 then
        minetest.set_node(w.nodes[i].pos, {name="air"})
    else
        minetest.set_node_level(w.nodes[i].pos, to_set)
    end

    -- minetest.add_particle({
    --     size = 2,
    --     pos = w.pos,
    --     texture = "white.png^[colorize:#7af:255",
    --     velocity = (w.nodes[i].pos - w.pos) * 5,
    --     expirationtime = 0.1,
    --     glow = 14,
    -- })

    if remainder <= this.min_destroy_threshold then
        minetest.set_node(w.pos, {name="air"})
        w.node.param2 = 0
        return 0
    end

    w.node.param2 = remainder
    minetest.set_node_level(w.pos, w.node.param2)
    -- minetest.log("actual level is " .. minetest.get_node_level(w.pos))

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


-- gets the starting shell for all the data we're about to look at
-- passing this one ref around is probably a lot lighter than recalculating it constantly...
local function get_flow_shell(pos)
    local w = {}
    w.pos = pos
    w.node = minetest.get_node(pos)
    w.ndef = minetest.registered_nodes[w.node.name]
    w.group = w.ndef._liquid_group
    w.nodes = {
        false,false,false,false,false,false
    }
    return w
end

local function try_flow_horizontal(w)
end


-- on_timer:
function pmb_liquids.dynamic.test_flow(pos)
    -- get info about this node
    local w = get_flow_shell(pos)
    if not w.group then return false end

    -- get node below data
    pmb_liquids.dynamic.get_adj(w, 2)

    --> if water below, merge if space for this
    if w.nodes[2].can_mix and w.nodes[2].node.param2 < 64 then
        pmb_liquids.dynamic.flow_to(w, 2, 1, false, false, 1)
        debug_particle(w.nodes[2].pos, "#58f")
        if w.node.param2 <= this.min_destroy_threshold then return false end
    end

    --> if level < some level, destroy to prevent too much spread
    if w.node.param2 <= this.min_destroy_threshold then
        minetest.set_node(pos, {name="air"})
        debug_particle(w.pos, "#f01")
        return false -- stop timer
    end

    --> if floodable below, move to that pos
    if w.nodes[2].ndef.floodable then
        local mult = (1 - (w.node.param2 / 64)) * 4 + 1
        pmb_liquids.dynamic.flow_to(w, 2, 1, true, false, -mult)
        debug_particle(w.nodes[2].pos, "#00f")
        return true
    end

    -- try adjacent nodes to flow to, but only try one random one at a time
    local try_index = get_random_adjacent(w)
    for i = 3, #w.nodes do repeat
        local m = w.nodes[try_index]
        if (try_index < 3) or (not m) then break end
        if m.ndef.floodable then
            pmb_liquids.dynamic.flow_to(w, try_index, 0.5, true, false, 0)
            debug_particle(w.nodes[try_index].pos, "#f0f")
            return true
        elseif m.can_mix and m.node.param2 < w.node.param2 then
            pmb_liquids.dynamic.flow_to(w, try_index, 0.2, false, true, 0.95)
            debug_particle(w.nodes[try_index].pos, "#ffa")
            return true
        end
        -- when it loops again, this new random adjacent node will be used
        try_index = get_random_adjacent(w)
    until true end

    if w.node.param2 > pmb_liquids.dynamic.renewable_level_threshold then
        w.node.param2 = 64
        minetest.set_node_level(w.pos, w.node.param2)
        return false
    end

    -- if no update this tick, stop timer
    debug_particle(w.pos, "#fff")
    return false
end



local liquid_viscosity = 0.5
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
    pointable = true,
    diggable = false,
    floodable = false,
    buildable_to = true,
    liquid_viscosity = 0,
    post_effect_color = {a=200, r=0x23, g=0x3E, b=0x6C},
    on_timer = function(pos)
        -- local ts = os.clock()
        if pmb_liquids.dynamic.test_flow(pos) then
            start_timer_at(pos, liquid_viscosity)
            trigger_adjacent(pos, liquid_viscosity + 0.5)
        end
        -- accrue(os.clock() - ts)
    end,
    on_construct = function(pos)
        start_timer_at(pos, liquid_viscosity)
    end,
    after_place_node = function(pos, placer, itemstack, pointed_thing)
        minetest.set_node_level(pos, 63)
    end,
    _on_node_update = function(pos, cause, user, count, payload)
        start_timer_at(pos, liquid_viscosity)
    end,
    _liquid_group = "dynamic_water",
    _liquid_type = "water",
    _liquid_viscosity = liquid_viscosity
})


