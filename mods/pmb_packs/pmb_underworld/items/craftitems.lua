local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("pmb_underworld:cortite_rod", {
	description = S("Cortite Rod"),
	inventory_image = "pmb_underworld_cortite_rod.png",
	groups = { item_cortite_rod = 1, craftitem = 1, cortite = 1, },
})
if true then
    local s = "pmb_underworld:cortite"
    minetest.register_craft({
        output = "pmb_underworld:cortite_rod",
        recipe = {
        {s},
        {s},
        {s},
        },
    })
end

minetest.register_craftitem("pmb_underworld:lava_coral_bulb", {
	description = S("Lava Coral Bulb"),
	inventory_image = "pmb_underworld_lava_coral_bulb.png",
	groups = { item_lava_coral_bulb = 1, craftitem = 1, lava_coral = 1, },
})
