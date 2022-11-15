local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)


minetest.register_node('pmb_stone:stone_brick', {
    description = pmb_util.desc(S("Stone Brick"), "grey"),
    groups = { full_solid = 1, item_stone_brick = 1, underworld = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_brick.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local g = "pmb_stone:cobble"
    minetest.register_craft({
        output = "pmb_stone:stone_brick 4",
        recipe = {
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:stone_brick")


minetest.register_node('pmb_stone:stone_brick_fine', {
    description = pmb_util.desc(S("Fine Stone Brick"), "grey"),
    groups = { full_solid = 1, item_stone_brick_fine = 1, underworld = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_brick_fine.png"},
    sounds = pmb_sounds.default_stone(),
})
if true then
    local s = "pmb_stone:cobble"
    local g = "pmb_stone:stone_brick"
    minetest.register_craft({
        output = "pmb_stone:stone_brick_fine 6",
        recipe = {
        {s, s},
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_stone:stone_brick_fine")


minetest.register_node('pmb_stone:stone_brick_ornate', {
    description = pmb_util.desc(S("Stone Brick Pillar"), "grey"),
    groups = { full_solid = 1, item_stone_brick_ornate = 1, underworld = 1, oddly_breakable_by_hand = 3, cracky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_stone_brick_ornate_top.png", "pmb_stone_brick_ornate_top.png", "pmb_stone_brick_ornate.png"},
    sounds = pmb_sounds.default_stone(),
    paramtype2 = "facedir",
    after_place_node = function(pos, placer, itemstack, pointed_thing)
        pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing, {offset = 0})
    end,
})
if true then
    local g = "pmb_stone:stone_brick"
    minetest.register_craft({
        output = "pmb_stone:stone_brick_ornate 3",
        recipe = {
        {g},
        {g},
        {g},
        },
    })
end
