local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)




---------------------------------------------------
-----------------------WOOD------------------------
---------------------------------------------------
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
		damage_groups = { fleshy = 1, cracky = 1},
    },
    groups = { pickaxe = 1 },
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
            snappy = {
                times = { 0.6 },
                uses = 0,
            },
        },
		damage_groups = { fleshy = 1, choppy = 1},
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
		damage_groups = { fleshy = 1, crumbly = 1},
    },
    groups = { shovel = 1 },
})

---------------------------------------------------
-----------------------STONE-----------------------
---------------------------------------------------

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
		damage_groups = { fleshy = 1, cracky = 2},
    },
    groups = { pickaxe = 2 },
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
            snappy = {
                times = { 0.25 },
                uses = 0,
            },
        },
		damage_groups = { fleshy = 2, choppy = 2},
    },
    groups = { axe = 2 },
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
		damage_groups = { fleshy = 1, crumbly = 2},
    },
    groups = { shovel = 2 },
})

---------------------------------------------------
-----------------------IRON------------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:iron_pickaxe", {
    description = S("An iron pickaxe"),
    inventory_image = "pmb_iron_pickaxe.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                times = { .5, .7, 1 },
                uses = 192,
            },
        },
		damage_groups = { fleshy = 2, cracky = 3},
    },
    groups = { pickaxe = 3 },
})

minetest.register_tool("pmb_tools:iron_axe", {
    description = S("An iron axe"),
    inventory_image = "pmb_iron_axe.png",
    tool_capabilities = {
        groupcaps = {
            choppy = {
                times = { 0.25 },
                uses = 192,
            },
            snappy = {
                times = { 0.15 },
                uses = 0,
            },
        },
		damage_groups = { fleshy = 3, choppy = 3},
    },
    groups = { axe = 3 },
})

minetest.register_tool("pmb_tools:iron_shovel", {
    description = S("An iron shovel"),
    inventory_image = "pmb_iron_shovel.png",
    tool_capabilities = {
        groupcaps = {
            crumbly = {
                times = { 0.225 },
                uses = 192,
            },
        },
		damage_groups = { fleshy = 2, crumbly = 3},
    },
    groups = { shovel = 3 },
})

---------------------------------------------------
----------------------BRONZE-----------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:bronze_pickaxe", {
    description = S("An bronze pickaxe"),
    inventory_image = "pmb_bronze_pickaxe.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                times = { 0.5, 0.7, 1 },
                uses = 128,
            },
        },
		damage_groups = { fleshy = 2, cracky = 3},
    },
    groups = { pickaxe = 3 },
})

minetest.register_tool("pmb_tools:bronze_axe", {
    description = S("An bronze axe"),
    inventory_image = "pmb_bronze_axe.png",
    tool_capabilities = {
        groupcaps = {
            choppy = {
                times = { 0.25 },
                uses = 128,
            },
            snappy = {
                times = { 0.15 },
                uses = 0,
            },
        },
		damage_groups = { fleshy = 3, choppy = 3},
    },
    groups = { axe = 3 },
})

minetest.register_tool("pmb_tools:bronze_shovel", {
    description = S("An bronze shovel"),
    inventory_image = "pmb_bronze_shovel.png",
    tool_capabilities = {
        groupcaps = {
            crumbly = {
                times = { 0.225 },
                uses = 128,
            },
        },
		damage_groups = { fleshy = 2, crumbly = 3},
    },
    groups = { shovel = 3 },
})

---------------------------------------------------
---------------------DIAMOND-----------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:diamond_pickaxe", {
    description = S("A diamond pickaxe"),
    inventory_image = "pmb_diamond_pickaxe.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                times = { 0.3, 0.5, 0.7, },
                uses = 1024,
            },
            magicky = {
                times = { 0.3, 1, 5, },
                uses = 512,
            },
        },
		damage_groups = { fleshy = 2, cracky = 4},
    },
    groups = { pickaxe = 4 },
})

minetest.register_tool("pmb_tools:diamond_axe", {
    description = S("A diamond axe"),
    inventory_image = "pmb_diamond_axe.png",
    tool_capabilities = {
        groupcaps = {
            choppy = {
                times = { 0.175, 0.2, 0.3 },
                uses = 1024,
            },
            snappy = {
                times = { 0.1 },
                uses = 0,
            },
        },
		damage_groups = { fleshy = 4, choppy = 4},
    },
    groups = { axe = 4 },
})

minetest.register_tool("pmb_tools:diamond_shovel", {
    description = S("A diamond shovel"),
    inventory_image = "pmb_diamond_shovel.png",
    tool_capabilities = {
        groupcaps = {
            crumbly = {
                times = { 0.125, 0.2, 0.3 },
                uses = 1024,
            },
        },
		damage_groups = { fleshy = 2, crumbly = 4},
    },
    groups = { shovel = 4 },
})

dofile(mod_path .. DIR_DELIM .. "crafting.lua")
