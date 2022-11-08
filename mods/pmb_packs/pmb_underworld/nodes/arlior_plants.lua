
local arlior_box = {
    type = "fixed",
    fixed = {
      -2/16, -8/16, -2/16,
      2/16, 4/16, 2/16,
    }
}

pmb_underworld.arlior = {}

function pmb_underworld.arlior.register_arlior(name, color, node_name)
    node_name = node_name or string.lower(name)
    minetest.register_node('pmb_underworld:arlior_'..node_name, {
        description = "Arlior "..name,
        drawtype = "plantlike",
        waving = 1,
        paramtype = "light",
        paramtype2 = "meshoptions",
        param2 = 8,
        inventory_image = "pmb_underworld_arlior_"..node_name..".png",
        wield_image = "pmb_underworld_arlior_"..node_name..".png",
        walkable = false,
        is_ground_content = true,
        sunlight_propagates = true,
        selection_box = arlior_box,
        groups = { attached_node = 1, ["item_arlior_"..node_name] = 1, arlior = 1, dig_immediate = 3, flora = 1, },
        tiles = {"pmb_underworld_arlior_"..node_name..".png"},
        sounds = pmb_sounds.default_plant(),
        -- on_place = function(itemstack, placer, pointed_thing)
        --     return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
        -- end,
        on_construct = function(pos)
            local node = minetest.get_node(pos)
            node.param2 = 8 -- this makes it randomly offset horizontally
            minetest.swap_node(pos, node, true)
        end,
        -- light_source = 3,
    })
end

pmb_underworld.arlior.register_arlior("Stem", "blue", "stem")
-- pmb_underworld.arlior.register_arlior("Fola", "blue", "fola")

minetest.register_node('pmb_underworld:arlior_fola', {
    description = "Arlior fola",
    drawtype = "plantlike",
    waving = 1,
    paramtype = "light",
    paramtype2 = "meshoptions",
    param2 = 8,
    inventory_image = "pmb_underworld_arlior_fola.png",
    wield_image = "pmb_underworld_arlior_fola.png",
    walkable = false,
    is_ground_content = true,
    sunlight_propagates = true,
    selection_box = arlior_box,
    groups = { attached_node = 1, item_arlior_fola = 1, arlior = 1, dig_immediate = 3, flora = 1, },
    tiles = {"pmb_underworld_arlior_fola.png"},
    sounds = pmb_sounds.default_plant(),
    -- on_place = function(itemstack, placer, pointed_thing)
    --     return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
    -- end,
    on_construct = function(pos)
        local node = minetest.get_node(pos)
        node.param2 = 8 -- this makes it randomly offset horizontally
        minetest.swap_node(pos, node, true)
    end,
    -- light_source = 3,
})


minetest.register_node('pmb_underworld:arlior_mushroom_blue', {
    description = "Arlior Blue Mushroom",
    drawtype = "plantlike",
    waving = 1,
    paramtype = "light",
    paramtype2 = "meshoptions",
    param2 = 8,
    inventory_image = "pmb_underworld_arlior_mushroom_blue.png",
    wield_image = "pmb_underworld_arlior_mushroom_blue.png",
    walkable = false,
    is_ground_content = true,
    sunlight_propagates = true,
    selection_box = arlior_box,
    groups = { attached_node = 1, item_arlior_mushroom_blue = 1, mushroom = 1, dig_immediate = 3, flora = 1, },
    tiles = {"pmb_underworld_arlior_mushroom_blue.png"},
    sounds = pmb_sounds.default_plant(),
    -- on_place = function(itemstack, placer, pointed_thing)
    --     return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
    -- end,
    on_construct = function(pos)
        local node = minetest.get_node(pos)
        node.param2 = 8 -- this makes it randomly offset horizontally
        node.param1 = 238
        minetest.swap_node(pos, node, true)
    end,
    on_destruct = function(pos)
        local node = minetest.get_node(pos)
        minetest.log(node.param1)
    end,
    light_source = 4,
})
