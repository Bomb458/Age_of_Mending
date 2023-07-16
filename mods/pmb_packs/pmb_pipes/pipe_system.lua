

function pmb_pipes.is_in_filter(itemname, filter)
    for _, catch in pairs(filter) do
        if itemname == catch or minetest.get_item_group(itemname, catch) ~= 0 then
            return true
        end
    end
    return false
end

function pmb_pipes.get_first_stack(from_inv, invname, filter)
    for i=1, from_inv:get_size(invname) do
        local istack = from_inv:get_stack(invname, i)
        if (not istack:is_empty())
        and ((not filter) or (filter
            and pmb_pipes.is_in_filter(istack:get_name(), filter))) then
            return i
        end
    end
    return false
end


function pmb_pipes.move_item_to(from_pos, to_pos, amount, options)
    options = options or {}
    -- node coming from
    local from_meta = minetest.get_meta(from_pos)
    local from_inv = from_meta:get_inventory()
    local invname = "main"
    if (not from_inv:is_empty("main")) then
        invname = "main"
    elseif (not from_inv:is_empty("output")) then
        invname = "output"
    else
        return false
    end

    if not amount then amount = 1 end

    -- get the first stack and it's location
    local index = pmb_pipes.get_first_stack(from_inv, invname, options.filter)
    if not index then return false end
    local itemstack = from_inv:get_stack(invname, index)
    -- going to
    local to_meta = minetest.get_meta(to_pos)
    local to_inv = to_meta:get_inventory()
    local to_node_def = minetest.registered_nodes[minetest.get_node(to_pos).name]

    local newstack = ItemStack(itemstack)
    local oldstack = ItemStack(itemstack)
    local take = math.min(oldstack:get_count(), amount)
    newstack:set_count(take)
    oldstack:set_count(oldstack:get_count() - take)

    if to_node_def._on_input_item then
        newstack = to_node_def._on_input_item(to_pos, newstack)
        from_inv:set_stack(invname, index, oldstack)
        if newstack:get_count() > 0 then
            from_inv:add_item(invname, newstack)
        end
    elseif to_inv:room_for_item("main", newstack) then
        from_inv:set_stack(invname, index, oldstack)
        minetest.after(0.001, function ()
            if (not to_inv) then return end
            newstack = to_inv:add_item("main", newstack)
            if newstack:get_count() ~= 0 then
                minetest.add_item(to_pos, newstack)
            end
        end)
    else
        return false
    end


    -- show the items moving for debug
    minetest.add_particle({
        pos = to_pos,
        velocity = vector.new(0, 3, 0),
        texture = "pmb_pipes_pipe.png",
    })
    return true
end

function pmb_pipes.set_meta_vector(pos, v)
    local meta = minetest.get_meta(pos)
    meta:set_int("v_x", v.x)
    meta:set_int("v_y", v.y)
    meta:set_int("v_z", v.z)
end
function pmb_pipes.get_meta_vector(pos)
    local meta = minetest.get_meta(pos)
    local vect = vector.new(meta:get_int("v_x"), meta:get_int("v_y"), meta:get_int("v_z"))
    return vect
end
