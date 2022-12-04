local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_tool("pmb_underworld:mythril_pickaxe", {
    description = pmb_util.desc(S("Mythril Pickaxe"), "yellow"),
    _tt_uses = 2048,
    inventory_image = "pmb_underworld_mythril_pickaxe.png",
	tool_capabilities = pmb_util.register_tool_cap("pmb_underworld:mythril_pickaxe", {
        groupcaps = {
            cracky = {
                max_drop_level = 6,
                times = { 0.3, 0.3, 0.3, 0.6, 0.8, 10 },
                uses = 2048,
            },
            magicky = {
                max_drop_level = 4,
                times = { 0.2, 0.25, 2, 3 },
                uses = 2048,
            },
        },
		damage_groups = { fleshy = 4, cracky = 6, sharp = 4 },
    }),
    groups = { pickaxe = 5 },
})
if true then
    local r = "pmb_underworld:cortite_rod"
    local m = "pmb_underworld:mythril"
    minetest.register_craft({
        output = "pmb_underworld:mythril_pickaxe",
        recipe = {
        {m, m, m},
        {"",r,""},
        {"",r,""},
        },
    })
end
