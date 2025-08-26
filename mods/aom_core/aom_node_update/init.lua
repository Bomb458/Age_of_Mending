

-- This is intended to form a node update system, where if a node is updated,
-- it notifies its neighbours in case they need to do something in response.

aom_node_update = {}


aom_node_update.update_functions = {}


local calls = 0
local call_limit = 500 -- per step

local function reset_calls(dtime)
    -- if calls ~= 0 then
    --   core.log(calls)
    -- end
    if calls > call_limit then
        core.log("WARNING! TOO MANY NODE UPDATES ARE HAPPENING.")
    end
    calls = 0
end

core.register_globalstep(reset_calls)

function aom_node_update.register_on_node_update(func)
    aom_node_update.update_functions[#aom_node_update.update_functions+1] = func
end

local adjacent = {
    [1] = vector.new(0, 1, 0),
    [2] = vector.new(0, -1, 0),
    [3] = vector.new(1, 0, 0),
    [4] = vector.new(-1, 0, 0),
    [5] = vector.new(0, 0, 1),
    [6] = vector.new(0, 0, -1),
}

local function propagate(pos, cause, user, count, delay, payload, last_pos)
    local offset = 2 -- math.random(0, 5)
    for i=1, #adjacent do
        local p = adjacent[(i + offset) % 6 + 1]
        local v = vector.add(pos, p)
        if (not last_pos) or not vector.equals(v, last_pos) then
            aom_node_update.update_node(v, cause, user, count-1, delay, payload, pos)
        end
    end
end

function aom_node_update.update_node_propagate(pos, cause, user, count, delay, payload, last_pos)
    if not delay then delay = 0.1 end
    -- only allow a certain limit on total updates per server step
    if calls > call_limit then
        return false end

    -- only allow 15 recursions per update
    if count <= 0 then return end

    if not last_pos then
        local ret = aom_node_update.update_node(pos, cause, user, count-1, delay, payload, pos)
        if not payload then payload = ret end
    end
    if delay == 0 then
        propagate(pos, cause, user, count, delay, payload, last_pos)
    else
        core.after(delay, propagate, pos, cause, user, count, delay, payload, last_pos)
    end
end

function aom_node_update.update_node(pos, cause, user, count, delay, payload, last_pos)
    if count <= 0 then return false end

    local ndef = core.registered_nodes[(core.get_node(pos).name)]

    if ndef then
        local updated = false
        if ndef._on_node_update then
            calls = calls + (cause == "liquid" and 0.01 or 1)
            -- allow the payload to propogate
            local ret = ndef._on_node_update(pos, cause, user, count-1, payload, last_pos)
            if ret ~= false and ret ~= nil then
                if type(ret) == "table" then payload = ret end
                updated = true
            end
        end
        -- go through the registered update funcs and if any of them return true, propogate the update
        for _, node_func in ipairs(aom_node_update.update_functions) do
            if node_func(pos, cause, user, count, delay, payload, last_pos) then
                updated = true
            end
        end

        if updated then
            aom_node_update.update_node_propagate(pos, cause, user, count, delay, payload, last_pos)
            return payload or true
        end
    end
end

function aom_node_update.trigger_dig(pos, digger)
    aom_node_update.update_node_propagate(pos, "dig", digger, 15)
end
function aom_node_update.trigger_place(pos, placer)
    aom_node_update.update_node_propagate(pos, "place", placer, 15)
end
function aom_node_update.trigger_punch(pos, puncher)
    aom_node_update.update_node(pos, "punch", puncher, 15)
end


core.register_on_dignode(
    function(pos, oldnode, digger)
        aom_node_update.trigger_dig(pos, digger)
    end
)
core.register_on_placenode(
    function(pos, oldnode, placer)
        aom_node_update.trigger_place(pos, placer)
    end
)
core.register_on_punchnode(
    function(pos, node, puncher, pointed_thing)
        aom_node_update.trigger_punch(pos, puncher)
    end
)

core.register_on_liquid_transformed(function(pos_list, node_list)
    -- local time = os.clock()
    for i, pos in ipairs(pos_list) do repeat
        local prev_ndef = core.registered_nodes[node_list[i].name]
        if prev_ndef and prev_ndef._liquid_type then
            break end
        local node = core.get_node(pos)
        local def = core.registered_nodes[node.name]
        if not def then break end

        if def._liquid_type ~= nil then
            aom_node_update.update_node_propagate(pos, "liquid", nil, 2, 0, nil, nil)
        end
    until true end
    -- core.log(dump((os.clock() - time) * 100))
end)

local core_set_node = core.set_node
core.set_node = function(pos, node, update)
    core_set_node(pos, node)
    if not update then return end
    aom_node_update.update_node_propagate(pos, "place", nil, 15)
end

