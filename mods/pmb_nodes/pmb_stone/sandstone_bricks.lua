local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)


minetest.register_node('pmb_stone:sandstone_brick', {
    description = pmb_util.desc(S("Sandstone Brick"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_sandstone_brick.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:sandstone"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick 4",
        recipe = {
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_brick")


minetest.register_node('pmb_stone:sandstone_cobble', {
    description = pmb_util.desc(S("Sandstone Brick"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_sandstone_cobble.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:sandstone"
    minetest.register_craft({
        output = "pmb_stone:sandstone_cobble 1",
        recipe = {
        {g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_cobble")


minetest.register_node('pmb_stone:sandstone_brick_fine', {
    description = pmb_util.desc(S("Fine Sandstone Brick"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick_fine = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_sandstone_brick_fine.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local s = "pmb_stone:sandstone"
    local g = "pmb_stone:sandstone_brick"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick_fine 6",
        recipe = {
        {s, s},
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_brick_fine")


minetest.register_node('pmb_stone:sandstone_brick_pillar', {
    description = pmb_util.desc(S("Sandstone Brick Pillar"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick_pillar = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_sandstone_brick_pillar_top.png", "pmb_stone_sandstone_brick_pillar_top.png", "pmb_stone_sandstone_brick_pillar.png"},
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    after_place_node = function(pos, placer, itemstack, pointed_thing)
        pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing, {offset = 0})
    end,
})
if true then
    local g = "pmb_stone:sandstone_brick"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick_pillar 3",
        recipe = {
        {g},
        {g},
        {g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_brick_pillar")


minetest.register_node('pmb_stone:sandstone_brick_ornate', {
    description = pmb_util.desc(S("Sandstone Brick Ornate"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick_ornate = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_sandstone_brick_ornate.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:sandstone_brick"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick_ornate 4",
        recipe = {
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_brick_ornate")


minetest.register_node('pmb_stone:sandstone_brick_lamp', {
    description = pmb_util.desc(S("Sandstone Brick Lamp"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick_lamp = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = pmb_util.node_light_unfck("pmb_stone_sandstone_brick_lamp.png"),
    sounds = pmb_sounds.default_stone(),
    light_source = 14,
})
if true then
    local g = "pmb_stone:sandstone_brick_ornate"
    local l = "pmb_lights:torch"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick_lamp 1",
        recipe = {
        {l},
        {g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:sandstone_brick_lamp")


local function place_long_brick(itemstack, placer, pointed_thing)
    local name = itemstack:get_name()
    local def = minetest.registered_nodes[name]
    if minetest.get_node(pointed_thing.under).name == name then
        itemstack:set_name(def._alternate)
        itemstack = minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_floor=true}, nil)
        itemstack:set_name(name)
    else
        itemstack = minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_floor=true}, nil)
    end
    return itemstack
end

minetest.register_node('pmb_stone:sandstone_brick_left', {
    _tt_long_desc = S("The Left side of a long Sandstone brick."),
    description = pmb_util.desc(S("Double Sandstone Brick (left)"), "grey"),
    groups = { full_solid = 1, item_sandstone_brick_long = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {
        -- top
        "pmb_stone_sandstone_brick_long_end_left.png",
        -- bottom
        "pmb_stone_sandstone_brick_long_end_left.png",
        -- right / east
        "pmb_stone_sandstone_brick_long_top.png",
        -- left / west
        "pmb_stone_sandstone_brick_long_top.png",
        -- behind / north (facedir)
        "pmb_stone_sandstone_brick_long_end_right.png",
        -- front / south (pointing at player)
        "pmb_stone_sandstone_brick_long_end_left.png",
    },
    inventory_image = "pmb_stone_sandstone_brick_long_inv.png^pmb_stone_brick_long_inv_L.png",
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "pmb_stone:sandstone_brick_right",
    on_place = place_long_brick,
})
if true then
    local g = "pmb_stone:sandstone_brick"
    minetest.register_craft({
        output = "pmb_stone:sandstone_brick_left 2",
        recipe = {
        {g, g},
        },
    })
end
minetest.register_node('pmb_stone:sandstone_brick_right', {
    description = pmb_util.desc(S("Double Sandstone Brick (right)"), "grey"),
    _tt_long_desc = S("The right side of a long Sandstone brick."),
    groups = { full_solid = 1, item_sandstone_brick_long = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {
        -- top
        "pmb_stone_sandstone_brick_long_end_right.png",
        -- bottom
        "pmb_stone_sandstone_brick_long_end_right.png",
        -- right / east
        "pmb_stone_sandstone_brick_long_top.png",
        -- left / west
        "pmb_stone_sandstone_brick_long_top.png",
        -- behind / north (facedir)
        "pmb_stone_sandstone_brick_long_end_left.png",
        -- front / south (pointing at player)
        "pmb_stone_sandstone_brick_long_end_right.png",
    },
    inventory_image = "pmb_stone_sandstone_brick_long_inv.png^pmb_stone_brick_long_inv_R.png",
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "pmb_stone:sandstone_brick_left",
    drop = "pmb_stone:sandstone_brick_left",
    on_place = place_long_brick,
})
minetest.register_craft({
    output = "pmb_stone:sandstone_brick_right",
    recipe = {
    {"pmb_stone:sandstone_brick_left"},
    },
})
minetest.register_craft({
    output = "pmb_stone:sandstone_brick_left",
    recipe = {
    {"pmb_stone:sandstone_brick_right"},
    },
})
