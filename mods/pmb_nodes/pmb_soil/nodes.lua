

minetest.register_node('pmb_soil:sand', {
  description = 'Dirt',
  groups = { item_sand = 1, oddly_breakable_by_hand = 3, falling_block = 1, },
  tiles = { 'pmb_surface_sand.png' },
})
minetest.register_node('pmb_soil:dirt', {
  description = 'Dirt',
  groups = { item_dirt = 1, oddly_breakable_by_hand = 3, soil = 1, dirt = 1, },
  tiles = { 'pmb_surface_dirt.png' },
})
minetest.register_node('pmb_soil:dirt_with_grass', {
  description = 'Dirt with Grass',
  groups = { item_dirt_with_grass = 1, oddly_breakable_by_hand = 3, soil = 1, dirt = 1, silk_touchable = 1, },
  tiles = {
    'pmb_surface_grass.png',
    'pmb_surface_dirt.png',
    'pmb_surface_grass_side.png',
  },
})




minetest.register_alias('pmb_nodes_surface:sand', 'pmb_soil:sand')
minetest.register_alias('pmb_nodes_surface:dirt', 'pmb_soil:dirt')
minetest.register_alias('pmb_nodes_surface:dirt_with_grass', 'pmb_soil:dirt_with_grass')
