


minetest.register_node("pmb_underworld:mythrite", {
    description = "Mythrite",
    groups = { item_mythrite = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_underworld_mythrite.png"},
    sounds = pmb_sounds.default_stone(),
    light_source = pmb_underworld.lava_rock_light + 2,
})
if true then
    local s = "pmb_underworld:lava_rock"
    local m = "pmb_underworld:mythril_strand"
    minetest.register_craft({
        output = "pmb_underworld:mythrite 8",
        recipe = {
        {s, s, s},
        {s, m, s},
        {s, s, s},
        },
    })
end
pmb_util.register_all_shapes("pmb_underworld:mythrite")


minetest.register_node('pmb_underworld:mythrite_brick', {
    description = "Mythrite Bricks",
    groups = { item_mythrite_brick = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_underworld_mythrite_brick.png"},
    sounds = pmb_sounds.default_stone(),
    light_source = pmb_underworld.lava_rock_light + 2,
})
if true then
    local s = "pmb_underworld:mythrite"
    minetest.register_craft({
        output = "pmb_underworld:mythrite_brick 4",
        recipe = {
        {s, s},
        {s, s},
        },
    })
end
pmb_util.register_all_shapes("pmb_underworld:mythrite_brick")


minetest.register_node('pmb_underworld:mythrite_lamp', {
    description = "Mythrite Lamp",
    groups = { item_mythrite_lamp = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 2, solid = 1, suffocates = 2 },
    tiles = {"pmb_underworld_mythrite_lamp.png"},
    sounds = pmb_sounds.default_stone(),
    light_source = 14,
})
if true then
    local s = "pmb_underworld:mythrite_brick"
    local m = "pmb_underworld:mythril_strand"
    local g = "pmb_underworld:glow_rock"
    minetest.register_craft({
        output = "pmb_underworld:mythrite_lamp 6",
        recipe = {
        {s, s, s},
        {m, g, m},
        {s, s, s},
        },
    })
end
minetest.register_node('pmb_underworld:mythrite_brick_fine', {
    description = "Fine Mythrite Bricks",
    groups = { item_mythrite_brick_fine = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 1, solid = 1, suffocates = 2 },
    tiles = {"pmb_underworld_mythrite_brick_fine.png"},
    sounds = pmb_sounds.default_stone(),
    light_source = pmb_underworld.lava_rock_light + 2,
})
if true then
    local s = "pmb_underworld:mythrite"
    local g = "pmb_underworld:mythrite_brick"
    minetest.register_craft({
        output = "pmb_underworld:mythrite_brick_fine 4",
        recipe = {
        {s, s},
        {g, g},
        {g, g},
        },
    })
end
pmb_util.register_all_shapes("pmb_underworld:mythrite_brick_fine")


-- minetest.register_node('pmb_underworld:mythrite_brick_ornate', {
--     description = "Ornate Mythrite Bricks",
--     groups = { item_mythrite_brick_ornate = 1, underworld = 1, oddly_breakable_by_hand = 3, magicky = 1, solid = 1, suffocates = 2 },
--     tiles = {"pmb_underworld_mythrite_brick_ornate.png"},
--     sounds = pmb_sounds.default_stone(),
--     light_source = pmb_underworld.lava_rock_light + 2,
-- })
-- if true then
--     local s = "pmb_underworld:mythrite_brick"
--     minetest.register_craft({
--         output = "pmb_underworld:mythrite_brick_ornate 4",
--         recipe = {
--         {s, s},
--         {s, s},
--         },
--     })
-- end
-- pmb_util.register_all_shapes("pmb_underworld:mythrite_brick_ornate")

