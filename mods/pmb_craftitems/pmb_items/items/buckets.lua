local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_items.bucket = {}

function pmb_items.bucket.put_liquid(itemstack, user, pointed_thing, liquid_node_name)
    if not itemstack then return nil end
    local pos
    if minetest.registered_nodes[minetest.get_node(pointed_thing.under).name].buildable_to then
        pos = pointed_thing.under
    elseif minetest.registered_nodes[minetest.get_node(pointed_thing.above).name].buildable_to then
        pos = pointed_thing.above
    else
        return itemstack
    end
    minetest.place_node(pos, {name=liquid_node_name})
    local sdef = minetest.registered_items[itemstack:get_name()]
    return ItemStack(sdef._empty)
end

function pmb_items.bucket.get_liquid(itemstack, user, pointed_thing)
    if not pointed_thing then return nil end
    local node = minetest.get_node(pointed_thing.under)
    local sdef = minetest.registered_items[itemstack:get_name()]
    if not sdef._filled then return itemstack end
    local filled = sdef._filled[node.name]
    if not filled then return itemstack end

    minetest.set_node(pointed_thing.under, {name="air"})
    return ItemStack(filled)
end

minetest.register_craftitem("pmb_items:wooden_bucket", {
	description = S("Wooden Bucket"),
	inventory_image = "pmb_wooden_bucket.png",
	groups = { item_wooden_bucket = 1, craftitem = 1, wooden_bucket = 1, },
    liquids_pointable = true,
    _filled = {
        ["pmb_nodes_surface:water_source"] = "pmb_items:wooden_bucket_water",
    },
    stack_max = 8,
    on_place = function(itemstack, user, pointed_thing)
        return pmb_items.bucket.get_liquid(itemstack, user, pointed_thing)
    end,
})
minetest.register_craftitem("pmb_items:wooden_bucket_water", {
	description = S("Wooden Bucket of Water"),
	inventory_image = "pmb_wooden_bucket_water.png",
	groups = { item_wooden_bucket_water = 1, craftitem = 1, wooden_bucket = 1, water_bucket = 1},
    stack_max = 1,
    _empty = "pmb_items:wooden_bucket",
    on_place = function(itemstack, user, pointed_thing)
        return pmb_items.bucket.put_liquid(itemstack, user, pointed_thing, "pmb_nodes_surface:water_source")
    end,
})

minetest.register_craft({
    output = "pmb_items:wooden_bucket",
    recipe = {
        {"",             "group:stick",  ""},
        {"group:planks", "",             "group:planks"},
        {"group:planks", "group:planks", "group:planks"},
    },
})
