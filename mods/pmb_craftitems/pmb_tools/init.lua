local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)




---------------------------------------------------
-----------------------WOOD------------------------
---------------------------------------------------
-- Pickaxes
minetest.register_tool("pmb_tools:wooden_pickaxe", {
    description = pmb_util.desc(S("Wooden Pickaxe"), "grey"),
    _tt_uses = 32,
    inventory_image = "pmb_wooden_pickaxe.png",
	tool_capabilities = pmb_util.register_tool_cap("pmb_tools:wooden_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 1,
                times = { 1 },
                uses = 32,
            },
        },
		damage_groups = {
            pierce=1,
        },
    }),
    groups = { pickaxe = 1 },
})

-- Axes
minetest.register_tool("pmb_tools:wooden_axe", {
    description = pmb_util.desc(S("Wooden Axe"), "grey"),
    _tt_uses = 32,
    inventory_image = "pmb_wooden_axe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:wooden_axe", {
        full_punch_interval = 2,
        groupcaps = {
            choppy = {
                max_drop_level = 3,
                times = { 0.7 },
                uses = 32,
            },
            snappy = {
                max_drop_level = 3,
                times = { 0.6 },
                uses = 0,
            },
        },
		damage_groups = {
            slash=1,
            blunt=1,
        },
    }),
    groups = { axe = 1 },
})

-- Shovels
minetest.register_tool("pmb_tools:wooden_shovel", {
    description = pmb_util.desc(S("Wooden Shovel"), "grey"),
    _tt_uses = 32,
    inventory_image = "pmb_wooden_shovel.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:wooden_shovel", {
        groupcaps = {
            crumbly = {
                max_drop_level = 3,
                times = { 0.5 },
                uses = 32,
            },
        },
		damage_groups = {
            blunt=1,
        },
    }),
    groups = { shovel = 1 },
})

---------------------------------------------------
-----------------------STONE-----------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:stone_pickaxe", {
    description = pmb_util.desc(S("Stone Pickaxe"), "grey"),
    _tt_uses = 64,
    inventory_image = "pmb_stone_pickaxe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:stone_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 2,
                times = { .7, 1 },
                uses = 64,
            },
        },
		damage_groups = {
            pierce=2,
        },
    }),
    groups = { pickaxe = 2 },
})

minetest.register_tool("pmb_tools:stone_axe", {
    description = pmb_util.desc(S("Stone Axe"), "grey"),
    _tt_uses = 64,
    inventory_image = "pmb_stone_axe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:stone_axe", {
        full_punch_interval = 2,
        groupcaps = {
            choppy = {
                max_drop_level = 3,
                times = { 0.4 },
                uses = 64,
            },
            snappy = {
                max_drop_level = 3,
                times = { 0.25 },
                uses = 0,
            },
        },
		damage_groups = {
            slash=2,
            blunt=2,
        },
    }),
    groups = { axe = 2 },
})

minetest.register_tool("pmb_tools:stone_shovel", {
    description = pmb_util.desc(S("Stone Shovel"), "grey"),
    _tt_uses = 64,
    inventory_image = "pmb_stone_shovel.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:stone_shovel", {
        groupcaps = {
            crumbly = {
                max_drop_level = 3,
                times = { 0.35 },
                uses = 64,
            },
        },
		damage_groups = {
            blunt=2,
        },
    }),
    groups = { shovel = 2 },
})

---------------------------------------------------
-----------------------IRON------------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:iron_pickaxe", {
    description = pmb_util.desc(S("Iron Pickaxe"), "grey"),
    _tt_uses = 192,
    inventory_image = "pmb_iron_pickaxe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:iron_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 3,
                times = { .5, .7, 1 },
                uses = 192,
            },
        },
		damage_groups = {
            pierce=3,
        },
    }),
    groups = { pickaxe = 3 },
})

minetest.register_tool("pmb_tools:iron_axe", {
    description = pmb_util.desc(S("Iron Axe"), "grey"),
    _tt_uses = 192,
    inventory_image = "pmb_iron_axe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:iron_axe", {
        full_punch_interval = 2,
        groupcaps = {
            choppy = {
                max_drop_level = 3,
                times = { 0.25 },
                uses = 192,
            },
            snappy = {
                max_drop_level = 3,
                times = { 0.15 },
                uses = 0,
            },
        },
		damage_groups = {
            slash=3,
            blunt=2,
        },
    }),
    groups = { axe = 3 },
})

minetest.register_tool("pmb_tools:iron_shovel", {
    description = pmb_util.desc(S("Iron Shovel"), "grey"),
    _tt_uses = 192,
    inventory_image = "pmb_iron_shovel.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:iron_shovel", {
        groupcaps = {
            crumbly = {
                max_drop_level = 3,
                times = { 0.225 },
                uses = 192,
            },
        },
		damage_groups = {
            blunt=3,
        },
    }),
    groups = { shovel = 3 },
})

---------------------------------------------------
----------------------BRONZE-----------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:bronze_pickaxe", {
    description = pmb_util.desc(S("Bronze Pickaxe"), "grey"),
    _tt_uses = 128,
    inventory_image = "pmb_bronze_pickaxe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:bronze_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 3,
                times = { 0.5, 0.7, 1 },
                uses = 128,
            },
        },
		damage_groups = {
            pierce=3,
        },
    }),
    groups = { pickaxe = 3 },
})

minetest.register_tool("pmb_tools:bronze_axe", {
    description = pmb_util.desc(S("Bronze Axe"), "grey"),
    _tt_uses = 128,
    inventory_image = "pmb_bronze_axe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:bronze_axe", {
        full_punch_interval = 2,
        groupcaps = {
            choppy = {
                max_drop_level = 3,
                times = { 0.25 },
                uses = 128,
            },
            snappy = {
                max_drop_level = 3,
                times = { 0.15 },
                uses = 0,
            },
        },
		damage_groups = {
            pierce=3,
            slash=2,
        },
    }),
    groups = { axe = 3 },
})

minetest.register_tool("pmb_tools:bronze_shovel", {
    description = pmb_util.desc(S("Bronze Shovel"), "grey"),
    _tt_uses = 128,
    inventory_image = "pmb_bronze_shovel.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:bronze_shovel", {
        groupcaps = {
            crumbly = {
                max_drop_level = 3,
                times = { 0.225 },
                uses = 128,
            },
        },
		damage_groups = {
            blunt=2,
        },
    }),
    groups = { shovel = 3 },
})

---------------------------------------------------
---------------------DIAMOND-----------------------
---------------------------------------------------

minetest.register_tool("pmb_tools:diamond_pickaxe", {
    description = pmb_util.desc(S("Diamond Pickaxe"), "blue"),
    _tt_uses = 1024,
    inventory_image = "pmb_diamond_pickaxe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:diamond_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 4,
                times = { 0.3, 0.5, 0.7, 3.0 },
                uses = 1024,
            },
            magicky = {
                max_drop_level = 1,
                times = { 0.3, 1, 5, },
                uses = 512,
            },
        },
		damage_groups = {
            pierce=3,
        },
    }),
    groups = { pickaxe = 4 },
})

minetest.register_tool("pmb_tools:diamond_axe", {
    description = pmb_util.desc(S("Diamond Axe"), "blue"),
    _tt_uses = 1024,
    inventory_image = "pmb_diamond_axe.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:diamond_axe", {
        full_punch_interval = 2,
        groupcaps = {
            choppy = {
                max_drop_level = 3,
                times = { 0.175, 0.2, 0.3 },
                uses = 1024,
            },
            snappy = {
                max_drop_level = 3,
                times = { 0.1 },
                uses = 0,
            },
        },
		damage_groups = {
            slash=3,
            blunt=2,
        },
    }),
    groups = { axe = 4 },
})

minetest.register_tool("pmb_tools:diamond_shovel", {
    description = pmb_util.desc(S("Diamond Shovel"), "blue"),
    _tt_uses = 1024,
    inventory_image = "pmb_diamond_shovel.png",
    tool_capabilities = pmb_util.register_tool_cap("pmb_tools:diamond_shovel", {
        groupcaps = {
            crumbly = {
                max_drop_level = 3,
                times = { 0.125, 0.2, 0.3 },
                uses = 1024,
            },
        },
		damage_groups = {
            blunt=2,
        },
    }),
    groups = { shovel = 4 },
})

dofile(mod_path .. DIR_DELIM .. "crafting.lua")
