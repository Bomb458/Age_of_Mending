local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_stone = {}


minetest.register_node("pmb_stone:stone", {
    description = pmb_util.desc(S("Stone"), "grey"),
    _tt_long_desc = S("What type of stone? Yes."),
    groups = {
        full_solid = 1, nature = 1, stone = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png" },
    drop = "pmb_stone:cobble",
    sounds = pmb_sounds.default_stone(),
    -- light_source = 10,
}) pmb_util.register_all_shapes("pmb_stone:stone")

minetest.register_node("pmb_stone:sandstone", {
    description = pmb_util.desc(S("Sandstone"), "grey"),
    _tt_long_desc = S(""),
    groups = {
        full_solid = 1, nature = 1, sandstone = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, stone = 1 },
    tiles = { "pmb_stone_sandstone.png" },
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:stone")

minetest.register_node("pmb_stone:granite", {
    description = pmb_util.desc(S("Granite"), "grey"),
    groups = {
        full_solid = 1, nature = 1, granite = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, stone = 1, },
    tiles = { "pmb_stone_granite.png" },
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:granite")

minetest.register_node("pmb_stone:limestone", {
    description = pmb_util.desc(S("Limestone"), "grey"),
    groups = {
        full_solid = 1, nature = 1, limestone = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1,    stone = 1,    },
    tiles = { "pmb_stone_limestone.png" },
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:limestone")

minetest.register_node("pmb_stone:limestone_cobble", {
    description = pmb_util.desc(S("Cobbled Limestone"), "grey"),
    groups = {
        full_solid = 1, nature = 1, limestone_cobble = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, stone = 1, },
    tiles = { "pmb_stone_limestone_cobble.png" },
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:limestone_cobble")
minetest.register_craft({
        output = "pmb_stone:limestone_cobble",
        recipe = {{"pmb_stone:limestone"}},
})

minetest.register_node("pmb_stone:cobble", {
    description = pmb_util.desc(S("Cobblestone"), "grey"),
    groups = {
        full_solid = 1, nature = 1, cobble = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, stone = 1, },
    tiles = { "pmb_stone_cobble.png" },
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:cobble", {}, {remove_groups={"cobble"}})

minetest.register_node("pmb_stone:cobble_moss_1", {
    description = pmb_util.desc(S("Slightly Mossy Cobble"), "grey"),
    groups = {
        full_solid = 1, nature = 1, cobble_moss_1 = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1, stone = 1, mossy_stone = 1, },
    tiles = { "pmb_stone_cobble_moss_1.png" },
    drop = "pmb_stone:cobble_moss_1",
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:cobble_moss_1")

minetest.register_node("pmb_stone:cobble_moss_2", {
    description = pmb_util.desc(S("Very Mossy Cobble"), "grey"),
    groups = {
        full_solid = 1, nature = 1, cobble_moss_2 = 1, oddly_breakable_by_hand = 3,
        solid = 1, suffocates = 2, cracky = 1,    stone = 1, mossy_stone = 1, },
    tiles = { "pmb_stone_cobble_moss_2.png" },
    drop = "pmb_stone:cobble_moss_2",
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:cobble_moss_2")

minetest.register_node("pmb_stone:obsidian", {
    description = pmb_util.desc(S("Obsidian"), "grey"),
    groups = {
        full_solid = 1, nature = 1, obsidian = 1, oddly_breakable_by_hand = 3,
        cracky = 4, solid = 1, suffocates = 2, },
    tiles = {"pmb_obsidian.png"},
    sounds = pmb_sounds.default_stone(),
}) pmb_util.register_all_shapes("pmb_stone:obsidian", {}, {remove_groups={"obsidian"}})




minetest.register_node("pmb_stone:stone_iron_ore", {
    description = pmb_util.desc(S("Iron Ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, iron_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 2, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_iron_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 1,
        items = {
            {
                items = {"pmb_items:iron_nugget"},
            },
        },
    },
})

minetest.register_node("pmb_stone:stone_tin_ore", {
    description = pmb_util.desc(S("Tin Ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, tin_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 2, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_tin_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 1,
        items = {
            {
                items = {"pmb_items:tin_nugget"},
            },
        },
    },
})

minetest.register_node("pmb_stone:stone_copper_ore", {
    description = pmb_util.desc(S("Copper Ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, copper_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 2, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_copper_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 1,
        items = {
            {
                items = {"pmb_items:copper_nugget"},
            },
        },
    },
})

minetest.register_node("pmb_stone:stone_lapis_ore", {
    description = pmb_util.desc(S("Lapis Lazuli Ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, lapis_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 3, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_lapis_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 7,
        items = {
            {
                items = {"pmb_items:lapis_lazuli 2"},
            },
            {
                items = {"pmb_items:lapis_lazuli 2"},
                rarity = 2
            },
            {
                items = {"pmb_items:lapis_lazuli 3"},
                rarity = 6
            },
        },
    },
})

minetest.register_node("pmb_stone:stone_diamond_ore", {
    description = pmb_util.desc(S("Diamond Ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, diamond_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 3, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_diamond_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 1,
        items = {
            {
                items = {"pmb_items:diamond"},
            },
        },
    },
})

minetest.register_node("pmb_stone:stone_coal_ore", {
    description = pmb_util.desc(S("Coal ore"), "grey"),
    groups = {
        full_solid = 1, nature = 1, coal_ore = 1, solid = 1, oddly_breakable_by_hand = 3,
        suffocates = 2, cracky = 2, stone = 1, silk_touchable = 1 },
    tiles = { "pmb_stone_stone.png^pmb_coal_overlay.png" },
    sounds = pmb_sounds.default_stone(),
    drop = {
        max_items = 1,
        items = {
            {
                items = {"pmb_items:coal"},
            },
        },
    },
})





minetest.register_node("pmb_stone:bedrock", {
    description = pmb_util.desc(S("Bedrock"), "purple"),
    groups = {
        full_solid = 1, nature = 1, solid = 1, suffocates = 2, unobtainable = 1 },
    tiles = { "pmb_bedrock.png" },
    drop = "",
    sounds = pmb_sounds.default_stone(),
    sunlight_propagates = true,
    diggable = false,
    on_dig = function(pos, node, digger)
        local name = (digger:is_player() and digger:get_player_name()) or dump(digger)
        minetest.log("\n\n[!!!] Bedrock was dug at " .. tostring(pos) .. " by " .. name .. "\n\n")
    end
})

