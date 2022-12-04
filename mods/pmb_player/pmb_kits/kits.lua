local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_kits.add_to_kit("pistols", {
    {name="pmb_muskets:pistol_loaded"},
    {name="pmb_muskets:pistol_loaded"},
})

pmb_kits.add_to_kit("rifles", {
    {name="pmb_muskets:rifle_loaded"},
    {name="pmb_muskets:blunderbuss_loaded"},
})

pmb_kits.add_to_kit("food", {
    {name="pmb_items:baked_potato", count=50},
})

pmb_kits.add_to_kit("lights", {
    {name="pmb_lantern:iron"},
    {name="pmb_items:coal", count=10},
    {name="pmb_underworld:cortite_sceptre"},
    {name="pmb_underworld:glow_rock", count=80},
})

pmb_kits.add_to_kit("admin", {
    {name="pmb_admin_tools:teleport_to"},
    {name="pmb_admin_tools:fill"},
})
