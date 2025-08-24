local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("aom_fengold:gold_gilding", {
    -- TL: this is an item used to add gold plating and decoration to nodes
    description = S("Gold Gilding"),
    inventory_image = "aom_gold_gilding.png",
    groups = { item_gold_gilding = 1, craftitem = 1, bronze = 1, gilding = 1, },
})
minetest.register_craft({
    output = "aom_fengold:gold_gilding 64",
    type = "shapeless",
    recipe = { "aom_items:gold_sheet", "aom_items:tin_sheet"
    },
})
