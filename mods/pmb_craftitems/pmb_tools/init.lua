local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

dofile(mod_path .. DIR_DELIM .. "itemdrop.lua")

-- Pickaxes
minetest.register_tool("pmb_tools:wooden_pickaxe", {
    description = S("A wooden pickaxe"),
    inventory_image = "pmb_wooden_pickaxe.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                times = { 1 },
                uses = 32,
            },
        },
    },
    groups = { pickaxe = 1 },
})

minetest.register_tool("pmb_tools:stone_pickaxe", {
    description = S("A stone pickaxe"),
    inventory_image = "pmb_stone_pickaxe.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                times = { .7, 1 },
                uses = 64,
            },
        },
    },
    groups = { pickaxe = 2 },
})

-- Axes
minetest.register_tool("pmb_tools:wooden_axe", {
    description = S("A wooden axe"),
    inventory_image = "pmb_wooden_axe.png",
    tool_capabilities = {
        groupcaps = {
            choppy = {
                times = { 0.7 },
                uses = 32,
            },
        },
    },
    groups = { axe = 1 },
})

minetest.register_tool("pmb_tools:stone_axe", {
    description = S("A stone axe"),
    inventory_image = "pmb_stone_axe.png",
    tool_capabilities = {
        groupcaps = {
            choppy = {
                times = { 0.4 },
                uses = 64,
            },
        },
    },
    groups = { axe = 1 },
})

-- Shovels
minetest.register_tool("pmb_tools:wooden_shovel", {
    description = S("A wooden shovel"),
    inventory_image = "pmb_wooden_shovel.png",
    tool_capabilities = {
        groupcaps = {
            crumbly = {
                times = { 0.5 },
                uses = 32,
            },
        },
    },
    groups = { shovel = 1 },
})

minetest.register_tool("pmb_tools:stone_shovel", {
    description = S("A stone shovel"),
    inventory_image = "pmb_stone_shovel.png",
    tool_capabilities = {
        groupcaps = {
            crumbly = {
                times = { 0.35 },
                uses = 64,
            },
        },
    },
    groups = { shovel = 2 },
})

dofile(mod_path .. DIR_DELIM .. "crafting.lua")
