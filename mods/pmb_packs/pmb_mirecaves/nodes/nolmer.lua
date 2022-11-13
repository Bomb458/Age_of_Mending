local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

local nolmer = {
    light = 8,
    opacity = "c0",
}



minetest.register_node("pmb_mirecaves:nolmer", {
    description = pmb_util.desc(S("Stone_moss"), "grey"),
    groups = { item_nolmer = 1, mirecaves = 1, nolmer = 1, oddly_breakable_by_hand = 1, solid = 1, suffocates = 2 },
    tiles = {"pmb_mirecaves_nolmer.png^[colorize:#5d6acb"..nolmer.opacity..":255"},
    drawtype = "glasslike",
    use_texture_alpha = "blend",
    paramtype = 'light',
    drop = {
        max_items = 2,
        items = {
            {
                -- rarity = 1,
                items = {"pmb_mirecaves:nolmer"},
            },
        },
    },
    sounds = pmb_sounds.default_soil(),
    light_source = nolmer.light
})
pmb_util.register_all_shapes("pmb_mirecaves:nolmer")


local nolmera_box = {
    type = "fixed",
    fixed = {
      -5/16, -8/16, -5/16,
       5/16, -6/16,  5/16,
    }
}

local c = 2
for i=1, c do
    minetest.register_node("pmb_mirecaves:nolmera_"..i, {
        description = pmb_util.desc(S("Nolmera"), "green"),
        drawtype = "plantlike",
        waving = 1,
        paramtype = "light",
        paramtype2 = "meshoptions",
        param2 = 8 + 4 + 32,
        -- inventory_image = "pmb_mirecaves_nolmera.png",
        -- wield_image = "pmb_mirecaves_nolmera.png",
        walkable = false,
        is_ground_content = true,
        sunlight_propagates = true,
        selection_box = nolmera_box,
        groups = { attached_node = 1, item_arlior = 1, arlior = 1, dig_immediate = 3, flora = 1, },
        drop = "pmb_mirecaves:nolmera_1",
        tiles = {"pmb_mirecaves_nolmera_"..i..".png"},
        sounds = pmb_sounds.default_plant(),
        -- on_place = function(itemstack, placer, pointed_thing)
        --     return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
        -- end,
        on_construct = function(pos)
            local node = minetest.get_node(pos)
            node.name = "pmb_mirecaves:nolmera_" .. math.random(1,c)
            node.param2 = 8 + 2 + 32
            minetest.swap_node(pos, node, true)
        end,
        light_source = nolmer.light + 0
    })
end


nolmera_box = {
    type = "fixed",
    fixed = {
      -5/16, -8/16, -5/16,
       5/16,  8/16,  5/16,
    }
}
c = 1
for i=1, c do
    minetest.register_node("pmb_mirecaves:nolmera_vine_"..i, {
        description = pmb_util.desc(S("Nolmera"), "green"),
        drawtype = "plantlike",
        -- waving = 1,
        paramtype = "light",
        paramtype2 = "meshoptions",
        -- param2 = 8 + 4 + 32,
        -- inventory_image = "pmb_mirecaves_nolmera.png",
        -- wield_image = "pmb_mirecaves_nolmera.png",
        walkable = false,
        is_ground_content = true,
        sunlight_propagates = true,
        selection_box = nolmera_box,
        groups = {  item_arlior = 1, arlior = 1, dig_immediate = 3, flora = 1, },
        drop = "pmb_mirecaves:nolmera_vine_1",
        tiles = {"pmb_mirecaves_nolmera_vine_"..i..".png"},
        use_texture_alpha = "blend",
        sounds = pmb_sounds.default_plant(),
        -- on_place = function(itemstack, placer, pointed_thing)
        --     return pmb_util.only_place_above(itemstack, placer, pointed_thing, {"soil"})
        -- end,
        on_construct = function(pos)
            local node = minetest.get_node(pos)
            node.name = "pmb_mirecaves:nolmera_vine_" .. math.random(1,c)
            -- node.param2 = 8 + 2 + 32
            minetest.swap_node(pos, node, true)
        end,
        light_source = 10,
        _on_node_update = function(pos, cause, user, count, payload, last_pos)
            if cause == "dig" or cause == "place" then
                return pmb_util.is_pointable_node_above(pos)
            end
        end,
    })
end
