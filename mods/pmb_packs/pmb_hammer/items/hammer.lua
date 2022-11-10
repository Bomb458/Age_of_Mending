local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

local uses

uses = 256
minetest.register_tool("pmb_hammer:iron_hammer", {
    description = S("Iron Hammer"),
    inventory_image = "pmb_hammer_iron_hammer.png",
    tool_capabilities = {
        groupcaps = {
            cracky = {
                maxlevel = 3,
                uses = uses,
            },
            crumbly = {
                maxlevel = 3,
                uses = uses,
            },
            choppy = {
                maxlevel = 3,
                uses = uses,
            },
            snappy = {
                maxlevel = 3,
                uses = uses,
            },
        },
    },
    groups = { hammer = 2 },
    on_use = pmb_hammer.get_paint_node_from_pointed,
    on_place = pmb_hammer.paint_node,
})
