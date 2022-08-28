pmb_fluid_api = {}

pmb_fluid_api.box = { -0.5, -0.5, -0.5, 0.5, 0.5, 0.5 }

function pmb_fluid_api.register_fluid(name, nodedef)
    nodedef.groups.dynamic_fluid = 1
    nodedef.leveled = 64

    nodedef.drawtype = "nodebox"
    nodedef.node_box = {
        type = "leveled",
        fixed = pmb_fluid_api.box,
    }

    minetest.register_node(name, nodedef)
end

local flows = {
    vector.new(1, 0, 0),
    vector.new(-1, 0, 0),
    vector.new(0, 0, 1),
    vector.new(0, 0, -1),
}

function pmb_fluid_api.flow(pos, to_name)
    local node = minetest.get_node(pos)

    local flow = vector.new(0, -1, 0)
    local flow_pos = vector.add(flow, pos)
    local flow_node = minetest.get_node(flow_pos)
    if flow_node.name == to_name or flow_node.name == "air" then
        minetest.set_node(flow_pos, node)
        minetest.set_node(pos, flow_node)
        return
    end
    local offset = math.random(4)
    for i = 1, 4 do
        flow = flows[(offset + i) % 4 + 1]
        flow_pos = vector.add(flow, pos)
        flow_node = minetest.get_node(flow_pos)
        if flow_node.name == to_name or flow_node.name == "air" then
            minetest.set_node(flow_pos, node)
            minetest.set_node(pos, flow_node)
            return
        end
    end
end

function pmb_fluid_api.flow_maybe(chance)
    return function(pos)
        if math.random() < chance then
            pmb_fluid_api.flow(pos)
        end
    end
end

function pmb_fluid_api.register_flow(from_name, to_name)
    local nodedef = minetest.registered_nodes[from_name]

    minetest.register_abm({
        label = "Fluid flow "..from_name,
        nodenames = { from_name },
        neighbors = { to_name },
        interval = (.5 + nodedef.liquid_viscosity),
        chance = 1,
        action = function(pos)
            minetest.after(0, pmb_fluid_api.flow, pos, to_name)
        end
    })
end
