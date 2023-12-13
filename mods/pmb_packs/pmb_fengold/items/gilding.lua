local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

minetest.register_craftitem("pmb_fengold:gold_gilding", {
    description = S("Gold Gilding"),
    inventory_image = "pmb_gold_gilding.png",
    groups = { item_gold_gilding = 1, craftitem = 1, bronze = 1, gilding = 1, },
})
minetest.register_craft({
    output = "pmb_fengold:gold_gilding 64",
    type = "shapeless",
    recipe = { "pmb_items:gold_sheet", "pmb_items:tin_sheet"
    },
})
