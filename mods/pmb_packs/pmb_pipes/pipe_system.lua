

function pmb_pipes.get_first_stack(from_inv)
    for i=1, from_inv:get_size("main") do
        if not from_inv:get_stack("main", i):is_empty() then
            -- minetest.log("stack index "..i)
            return i
        end
    end
end


function pmb_pipes.move_item_to(from_pos, to_pos)
    -- node coming from
    local from_meta = minetest.get_meta(from_pos)
    local from_inv = from_meta:get_inventory()
    if from_inv:is_empty("main") then return false end

    -- get the first stack and it's location
    local index = pmb_pipes.get_first_stack(from_inv)
    local itemstack = from_inv:get_stack("main", index)
    -- going to
    local to_meta = minetest.get_meta(to_pos)
    local to_inv = to_meta:get_inventory()
    local to_node_def = minetest.registered_nodes[minetest.get_node(to_pos).name]

    local newstack = ItemStack(itemstack)

    if to_node_def._on_input_item then
        newstack = to_node_def._on_input_item(to_pos, newstack)
        from_inv:set_stack("main", index, newstack)
    elseif to_inv:room_for_item("main", itemstack) then
        from_inv:set_stack("main", index, nil)
        minetest.after(0.1, function ()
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
