local S = minetest.get_translator(minetest.get_current_modname())

minetest.register_node("pmb_surface:dirt", {
	description = S("Dirt"),
	tiles = {"pmb_dirt.png"},
	stack_max = 999,
	is_ground_content = true,
	groups = {
	},
})
