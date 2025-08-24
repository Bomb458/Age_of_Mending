local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

minetest.register_node("aom_underworld:mythrite", {
    description = S("Mythrite"),
    _tt_long_desc = S("Looking at it makes you feel nostalgic for some reason."),
    _tt_color = 3,
    groups = { full_solid = 1, material_mythrite = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"aom_underworld_mythrite.png"},
    sounds = aom_sounds.default_stone(),
    light_source = aom_underworld.mythrite_light,
    paramtype = "light",
})
if true then
    local s = "aom_underworld:lava_rock"
    local m = "aom_underworld:mythril_strand"
    minetest.register_craft({
        output = "aom_underworld:mythrite 8",
        recipe = {
        {s, s, s},
        {s, m, s},
        {s, s, s},
        },
    })
end
aom_util.register_all_shapes("aom_underworld:mythrite")


minetest.register_node('aom_underworld:mythrite_brick', {
    description = S("Mythrite Bricks"),
    _tt_color = 3,
    groups = { full_solid = 1, material_mythrite = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"aom_underworld_mythrite_brick.png"},
    sounds = aom_sounds.default_stone(),
    light_source = aom_underworld.mythrite_light,
    paramtype = "light",
})
if true then
    local s = "aom_underworld:mythrite"
    minetest.register_craft({
        output = "aom_underworld:mythrite_brick 4",
        recipe = {
        {s, s},
        {s, s},
        },
    })
end
aom_util.register_all_shapes("aom_underworld:mythrite_brick")


minetest.register_node('aom_underworld:mythrite_lamp', {
    description = S("Mythrite Lamp"),
    _tt_color = 3,
    groups = { full_solid = 1, material_mythrite_lamp = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"aom_underworld_mythrite_lamp.png"},
    sounds = aom_sounds.default_stone(),
    light_source = 14,
    paramtype = "light",
})
if true then
    local s = "aom_underworld:mythrite_brick"
    local g = "aom_underworld:glow_rock"
    minetest.register_craft({
        output = "aom_underworld:mythrite_lamp 8",
        recipe = {
        {s, s, s},
        {s, g, s},
        {s, s, s},
        },
    })
end
minetest.register_node('aom_underworld:mythrite_brick_fine', {
    description = S("Fine Mythrite Bricks"),
    groups = { full_solid = 1, material_mythrite = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 1, solid = 1, suffocates = 2 },
    tiles = {"aom_underworld_mythrite_brick_fine.png"},
    sounds = aom_sounds.default_stone(),
    light_source = aom_underworld.mythrite_light,
    paramtype = "light",
})
if true then
    local s = "aom_underworld:mythrite"
    local g = "aom_underworld:mythrite_brick"
    minetest.register_craft({
        output = "aom_underworld:mythrite_brick_fine 6",
        recipe = {
        {s, s},
        {g, g},
        {g, g},
        },
    })
end
aom_util.register_all_shapes("aom_underworld:mythrite_brick_fine")


minetest.register_node('aom_underworld:mythrite_brick_pillar', {
    description = S("Mythrite Brick Pillar"),
    _tt_color = 3,
    groups = { full_solid = 1, material_mythrite = 1, oddly_breakable_by_hand = 3, magicky = 1, solid = 1, suffocates = 2 },
    tiles = {"aom_underworld_mythrite_brick_pillar_top.png", "aom_underworld_mythrite_brick_pillar_top.png", "aom_underworld_mythrite_brick_pillar.png"},
    sounds = aom_sounds.default_stone(),
    light_source = aom_underworld.mythrite_light,
    paramtype = "light",
    paramtype2 = "facedir",
    on_place = aom_util.rotate_and_place,
})
if true then
    local g = "aom_underworld:mythrite_brick"
    minetest.register_craft({
        output = "aom_underworld:mythrite_brick_pillar 3",
        recipe = {
        {g},
        {g},
        {g},
        },
    })
end
aom_util.register_all_shapes("aom_underworld:mythrite_brick_pillar")
