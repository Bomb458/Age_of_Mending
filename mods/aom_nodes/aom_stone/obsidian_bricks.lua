local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)


minetest.register_node('aom_stone:obsidian_brick', {
    description = S("Obsidian Brick"),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"aom_stone_obsidian_brick.png"},
    sounds = aom_sounds.default_stone(),
})
aom_util.register_all_shapes("aom_stone:obsidian_brick")
aom_stone.register_craft({output = "aom_stone:obsidian_brick 4", items = {["aom_stone:obsidian"] = 4}})
aom_stone.register_craft({output = "aom_stone:obsidian 4", items = {["aom_stone:obsidian_brick"] = 4}})


minetest.register_node('aom_stone:obsidian_brick_fine', {
    description = S("Fine Obsidian Brick"),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"aom_stone_obsidian_brick_fine.png"},
    sounds = aom_sounds.default_stone(),
})
aom_util.register_all_shapes("aom_stone:obsidian_brick_fine")
aom_stone.register_craft({output = "aom_stone:obsidian_brick_fine 4", items = {["aom_stone:obsidian_brick"] = 4}})



minetest.register_node('aom_stone:obsidian_brick_ornate', {
    description = S("Obsidian Brick Ornate"),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"aom_stone_obsidian_brick_ornate.png"},
    sounds = aom_sounds.default_stone(),
})
aom_util.register_all_shapes("aom_stone:obsidian_brick_ornate")
aom_stone.register_craft({output = "aom_stone:obsidian_brick_ornate 4", items = {["aom_stone:obsidian_brick"] = 4}})



minetest.register_node('aom_stone:obsidian_brick_pillar', {
    description = S("Obsidian Brick Pillar"),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {"aom_stone_obsidian_brick_pillar_top.png", "aom_stone_obsidian_brick_pillar_top.png", "aom_stone_obsidian_brick_pillar.png"},
    sounds = aom_sounds.default_stone(),
    paramtype2 = "facedir",
    on_place = aom_util.rotate_and_place,
})
aom_util.register_all_shapes("aom_stone:obsidian_brick_pillar")
aom_stone.register_craft({output = "aom_stone:obsidian_brick_pillar 4", items = {["aom_stone:obsidian_brick"] = 4}})


minetest.register_node('aom_stone:obsidian_brick_lamp', {
    description = S("Obsidian Brick Lamp"),
    groups = { full_solid = 1, obsidian = 1, material_obsidian_lamp = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = aom_util.node_light_unfck("aom_stone_obsidian_brick_lamp.png"),
    sounds = aom_sounds.default_stone(),
    light_source = 14,
    paramtype = "light",
})
aom_util.register_all_shapes("aom_stone:obsidian_brick_lamp")
aom_stone.register_craft({
    output = "aom_stone:obsidian_brick_lamp 8",
    items = {
        ["aom_stone:obsidian_brick_ornate"] = 8,
        ["aom_lights:glow_rock"] = 1,
    }
})


local function place_long_brick(itemstack, placer, pointed_thing)
    itemstack = ItemStack(itemstack)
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

minetest.register_node('aom_stone:obsidian_brick_left', {
    description = S("Double Obsidian Brick (left)"),
    _tt_long_desc = S("The Left side of a long brick."),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {
        -- top
        "aom_stone_obsidian_brick_long_end_left.png",
        -- bottom
        "aom_stone_obsidian_brick_long_end_left.png",
        -- right / east
        "aom_stone_obsidian_brick_long_top.png",
        -- left / west
        "aom_stone_obsidian_brick_long_top.png",
        -- behind / north (facedir)
        "aom_stone_obsidian_brick_long_end_right.png",
        -- front / south (pointing at player)
        "aom_stone_obsidian_brick_long_end_left.png",
    },
    inventory_image = "aom_stone_obsidian_brick_long_inv.png^aom_stone_brick_long_inv_L.png",
    sounds = aom_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "aom_stone:obsidian_brick_right",
    on_place = place_long_brick,
})
aom_stone.register_craft({output = "aom_stone:obsidian_brick_left 4", items = {["aom_stone:obsidian_brick"] = 4}})

minetest.register_node('aom_stone:obsidian_brick_right', {
    description = S("Double Obsidian Brick (right)"),
    _tt_long_desc = S("The right side of a long brick."),
    groups = { full_solid = 1, obsidian = 1, material_obsidian = 1, oddly_breakable_by_hand = 3, cracky = 4, solid = 1, suffocates = 2 },
    tiles = {
        -- top
        "aom_stone_obsidian_brick_long_end_right.png",
        -- bottom
        "aom_stone_obsidian_brick_long_end_right.png",
        -- right / east
        "aom_stone_obsidian_brick_long_top.png",
        -- left / west
        "aom_stone_obsidian_brick_long_top.png",
        -- behind / north (facedir)
        "aom_stone_obsidian_brick_long_end_left.png",
        -- front / south (pointing at player)
        "aom_stone_obsidian_brick_long_end_right.png",
    },
    inventory_image = "aom_stone_obsidian_brick_long_inv.png^aom_stone_brick_long_inv_R.png",
    sounds = aom_sounds.default_stone(),
    paramtype2 = "facedir",
    _alternate = "aom_stone:obsidian_brick_left",
    drop = "aom_stone:obsidian_brick_left",
    on_place = place_long_brick,
})
aom_stone.register_craft({output = "aom_stone:obsidian_brick_left", items = {["aom_stone:obsidian_brick_right"] = 1}})
aom_stone.register_craft({output = "aom_stone:obsidian_brick_right", items = {["aom_stone:obsidian_brick_left"] = 1}})

