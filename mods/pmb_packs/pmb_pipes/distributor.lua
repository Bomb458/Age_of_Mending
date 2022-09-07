
local pipe_box1 = nil
local pipe_box = nil
if true then
    local pw = 8/16 -- width
    local pl = 8/16 -- length
    local pa = 4/16 -- length
    pipe_box1 = {
        type = "fixed",
        fixed = {
            -pa, -pa, -pa,
             pa,  pa,  pa
        },
    }
    pipe_box = {
        type = "connected",
        fixed = {
            -- {
            --     -pw*2,  pw-2/16, -pw*2,
            --      pw*2,  pw,       pw*2
            -- },
            {
                -pa, -pa, -pa,
                 pa,  pa,  pa
            },
        },
        connect_top = {
            -pw,  pl-4/16, -pw,
             pw,  pl,  pw
        },
        connect_bottom = {
            -pw, -pl, -pw,
             pw, -pl+4/16,  pw
        },
        connect_front = {
            -pw, -pw, -pl,
             pw,  pw, -pl+4/16
        },
        connect_left = {
            -pl, -pw, -pw,
            -pl+4/16,  pw,  pw
        },
        connect_back = {
            -pw, -pw,  pl-4/16,
             pw,  pw,  pl
        },
        connect_right = {
             pl-4/16, -pw, -pw,
             pl,  pw,  pw
        },
    }
end

local adjacent = {
    [0] = vector.new( 0,-1, 0),
    [1] = vector.new( 0, 1, 0),
    [2] = vector.new( 1, 0, 0),
    [3] = vector.new(-1, 0, 0),
    [4] = vector.new( 0, 0, 1),
    [5] = vector.new( 0, 0,-1),
}
local function get_adjacent_outputs(pos, exclude)
    local out = {}
    for i=0, #adjacent do
        local p = vector.add(pos, adjacent[i])
        if p ~= exclude then
            out[#out+1] = p
        end
    end
    return out
end

minetest.register_node('pmb_pipes:distributor', {
    description = "Storage distributor",
    groups = { dig_immediate = 3, choppy = 1, solid = 1, suffocates = 0, pipe = 1, distributor = 1},
    tiles = {"pmb_pipes_distributor_back.png", "pmb_pipes_distributor_front.png", "pmb_pipes_distributor.png",},
    sounds = pmb_sounds.default_wood(),
    paramtype = "light",
    sunlight_propagates = true,
    paramtype2 = "facedir",
    -- drawtype = "nodebox",
    -- node_box = pipe_box,
    connects_to = { "group:pipe", "group:storage", "group:chest", "group:cooker" },
    -- collision_box = pipe_box1,
    -- selection_box = pipe_box1,
    after_place_node = function(pos, placer, itemstack, pointed_thing)
        pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing)
        -- tell the game what node it's pointing into
        local dir = vector.subtract(pos, pointed_thing.under)
        pmb_pipes.set_meta_vector(pos, dir)
    end,
    on_timer = function(pos, elapsed)
        local from_pos = vector.multiply(pmb_pipes.get_meta_vector(pos), 1)
        from_pos = vector.add(pos, from_pos)
        local outputs = get_adjacent_outputs(pos, from_pos)
        for i=1, pmb_pipes.item_move_count*5 do
            pmb_pipes.move_item_to(from_pos, outputs[i % (#outputs)+1], 1)
        end
        return true
    end,
    on_construct = function(pos)
        -- set up the formspec and stuff
        local meta = minetest.get_meta(pos)
        -- meta:set_string("formspec",
        --     "size[10,8]"..
        --     "list[context;main;0,0;1,1;]"..
        --     pmb_inventory.player.get_formspec({x=0,y=3.5}))
        meta:set_string("infotext", "Siphon");
        -- local inv = meta:get_inventory()
        -- inv:set_size("main", 1)
        -- start the timer
        minetest.get_node_timer(pos):start(1.0)
    end,
        on_destruct = function(pos)
        pmb_inventory.drop_contents(pos)
    end
})
