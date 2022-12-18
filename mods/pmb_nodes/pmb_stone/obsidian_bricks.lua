local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)


minetest.register_node('pmb_stone:obsidian_brick', {
    description = pmb_util.desc(S("Obsidian Brick"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_obsidian_brick.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:obsidian"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick 4",
        recipe = {
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:obsidian_brick")


minetest.register_node('pmb_stone:obsidian_brick_fine', {
    description = pmb_util.desc(S("Fine Obsidian Brick"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick_fine = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_obsidian_brick_fine.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local s = "pmb_stone:obsidian"
    local g = "pmb_stone:obsidian_brick"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick_fine 6",
        recipe = {
        {s, s},
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:obsidian_brick_fine")



minetest.register_node('pmb_stone:obsidian_brick_ornate', {
    description = pmb_util.desc(S("Obsidian Brick Ornate"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick_ornate = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_obsidian_brick_ornate.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:obsidian_brick"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick_ornate 4",
        recipe = {
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:obsidian_brick_ornate")



minetest.register_node('pmb_stone:obsidian_brick_pillar', {
    description = pmb_util.desc(S("Obsidian Brick Pillar"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick_pillar = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_obsidian_brick_pillar_top.png", "pmb_stone_obsidian_brick_pillar_top.png", "pmb_stone_obsidian_brick_pillar.png"},
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    after_place_node = function(pos, placer, itemstack, pointed_thing)
        pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing, {offset = 0})
    end,
})
if true then
    local g = "pmb_stone:obsidian_brick"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick_pillar 3",
        recipe = {
        {g},
        {g},
        {g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:obsidian_brick_pillar")


minetest.register_node('pmb_stone:obsidian_brick_lamp', {
    description = pmb_util.desc(S("Obsidian Brick Lamp"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick_lamp = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = pmb_util.node_light_unfck("pmb_stone_obsidian_brick_lamp.png"),
    sounds = pmb_sounds.default_stone(),
    light_source = 14,
})
if true then
    local g = "pmb_stone:obsidian_brick"
    local l = "pmb_underworld:glow_rock"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick_lamp 8",
        recipe = {
        {g, g, g},
        {g, l, g},
        {g, g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:obsidian_brick_lamp")


local function place_long_brick(itemstack, placer, pointed_thing)
    local name = itemstack:get_name()
    local def = minetest.registered_nodes[name]
    if minetest.get_node(pointed_thing.under).name == name then
        itemstack:set_name(def._alternate)
        itemstack = minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_wall=true}, nil)
        itemstack:set_name(name)
    else
        itemstack = minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_wall=true}, nil)
    end
    return itemstack
end

minetest.register_node('pmb_stone:obsidian_brick_left', {
    _tt_long_desc = S("The Left side of a long obsidian brick."),
    description = pmb_util.desc(S("Double Obsidian Brick (left)"), "grey"),
    groups = { full_solid = 1, item_obsidian_brick_long = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {
        -- top (front)
        "pmb_stone_obsidian_brick_long_end_left.png^[transform6",
        -- bottom (behind)
        "pmb_stone_obsidian_brick_long_end.png^[transform",
        -- front (down)
        "pmb_stone_obsidian_brick_long_end_left.png^[transform1",
        -- behind (up)
        "pmb_stone_obsidian_brick_long_end_left.png^[transform7",
        -- right
        "pmb_stone_obsidian_brick_long_top.png^[transform4",
        -- left
        "pmb_stone_obsidian_brick_long_top.png^[transform6",
    },
    inventory_image = "pmb_stone_obsidian_brick_long_inv.png^pmb_stone_brick_long_inv_L.png",
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "pmb_stone:obsidian_brick_right",
    on_place = place_long_brick,
})
if true then
    local g = "pmb_stone:obsidian_brick"
    minetest.register_craft({
        output = "pmb_stone:obsidian_brick_left 2",
        recipe = {
        {g, g},
        },
    })
end
minetest.register_node('pmb_stone:obsidian_brick_right', {
    description = pmb_util.desc(S("Double Obsidian Brick (right)"), "grey"),
    _tt_long_desc = S("The right side of a long obsidian brick."),
    groups = { full_solid = 1, item_obsidian_brick_long = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {
        -- top (front when placed)
        "pmb_stone_obsidian_brick_long_end.png",
        -- bottom (behind)
        "pmb_stone_obsidian_brick_long_end_left.png^[transform6",
        -- front (down)
        "pmb_stone_obsidian_brick_long_end.png^[transform7",
        -- behind (up)
        "pmb_stone_obsidian_brick_long_end.png^[transform1",
        -- right
        "pmb_stone_obsidian_brick_long_top.png^[transform4",
        -- left
        "pmb_stone_obsidian_brick_long_top.png^[transform6",
    },
    inventory_image = "pmb_stone_obsidian_brick_long_inv.png^pmb_stone_brick_long_inv_R.png",
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "pmb_stone:obsidian_brick_left",
    drop = "pmb_stone:obsidian_brick_left",
    on_place = place_long_brick,
})
minetest.register_craft({
    output = "pmb_stone:obsidian_brick_right",
    recipe = {
    {"pmb_stone:obsidian_brick_left"},
    },
})
minetest.register_craft({
    output = "pmb_stone:obsidian_brick_left",
    recipe = {
    {"pmb_stone:obsidian_brick_right"},
    },
})
