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
    {name="pmb_admin_tools:camera"},
    {name="pmb_admin_tools:util"},
})

pmb_kits.add_to_kit("lava_brick", {
    {name="pmb_underworld:lava_rock", count=999},
    {name="pmb_underworld:lava_brick", count=999},
    {name="pmb_underworld:lava_brick_fine", count=999},
    {name="pmb_underworld:lava_brick_ornate", count=999},
    {name="pmb_underworld:lava_brick_pillar", count=999},
})

pmb_kits.add_to_kit("stone_brick", {
    {name="pmb_stone:cobble", count=999},
    {name="pmb_stone:stone_brick", count=999},
    {name="pmb_stone:stone_brick_fine", count=999},
    {name="pmb_stone:stone_brick_pillar", count=999},
    {name="pmb_stone:stone_brick_left", count=999},
})

pmb_kits.add_to_kit("arlior_brick", {
    {name="pmb_underworld:arlior", count=999},
    {name="pmb_underworld:arlior_brick", count=999},
    {name="pmb_underworld:arlior_brick_fine", count=999},
    {name="pmb_underworld:arlior_brick_ornate", count=999},
    {name="pmb_underworld:arlior_brick_pillar", count=999},
    {name="pmb_underworld:arlior_brick_lamp", count=999},
})

pmb_kits.add_to_kit("arlior", {
    {name="pmb_underworld:arlior", count=999},
    {name="pmb_underworld:arlioran", count=999},
    {name="pmb_underworld:arlior_mushroom_blue", count=999},
    {name="pmb_underworld:arlior_fola", count=999},
})

pmb_kits.add_to_kit("mythrite", {
    {name="pmb_underworld:mythrite", count=999},
    {name="pmb_underworld:mythrite_brick", count=999},
    {name="pmb_underworld:mythrite_brick_fine", count=999},
    -- {name="pmb_underworld:mythrite_brick_ornate", count=999},
    -- {name="pmb_underworld:mythrite_brick_pillar", count=999},
    {name="pmb_underworld:mythrite_lamp", count=999},
})

pmb_kits.add_to_kit("soil", {
    {name="pmb_soil:dirt", count=999},
    {name="pmb_soil:dirt_with_grass", count=999},
    {name="pmb_soil:forest_dirt", count=999},
    {name="pmb_soil:forest_grass", count=999},
    {name="pmb_soil:forest_grass_1", count=999},
    {name="pmb_soil:forest_grass_2", count=999},
    {name="pmb_soil:grass_snow", count=999},
    {name="pmb_soil:grass_variant_1", count=999},
    {name="pmb_soil:grass_variant_2", count=999},
    {name="pmb_soil:grass_variant_3", count=999},
    {name="pmb_soil:gravel", count=999},
    {name="pmb_soil:sand", count=999},
    {name="pmb_soil:clay", count=999},
})

local woodtypes = {"oak", "ash", "spruce"}
for i, n in pairs(woodtypes) do
    pmb_kits.add_to_kit(n, {
        {name="pmb_wood:"..n.."log", count=999},
        {name="pmb_wood:"..n.."leaves", count=999},
        {name="pmb_wood:"..n.."planks", count=999},
    })
end

