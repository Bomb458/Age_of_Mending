




function pmb_pipes.move_item_to(from_pos, to_pos)
    -- node coming from
    local from_meta = minetest.get_meta(from_pos)
    local from_inv = from_meta:get_inventory()
    if from_inv:is_empty("main") then return false end


    local itemstack = from_inv:get_stack("main", 1)
    -- going to
    local to_meta = minetest.get_meta(to_pos)
    local to_inv = to_meta:get_inventory()

    if not to_inv:room_for_item("main", itemstack) then
        return false
    end

    itemstack = to_inv:add_item("main", itemstack)
    from_inv:set_stack("main", 1, itemstack)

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
