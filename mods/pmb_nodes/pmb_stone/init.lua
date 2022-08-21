




minetest.register_node('pmb_stone:stone', {
  description = 'Stone',
  groups = { item_stone = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1,  silk_touchable = 1 },
  tiles = { 'pmb_stone_stone.png' },
  drop = 'pmb_stone:cobble',
  sounds = pmb_sounds_library.default_stone(),
})
-- minetest.register_node('pmb_stone:granite', {
--   description = 'Granite',
--   groups = { item_granite = 1, solid = 1, oddly_breakable_by_hand = 3,  stone = 1,  },
--   tiles = { 'pmb_stone_granite.png' },
-- })
minetest.register_node('pmb_stone:cobble', {
  description = 'Cobbled Stone',
  groups = { item_cobble = 1, solid = 1, oddly_breakable_by_hand = 3,  stone = 1,  },
  tiles = { 'pmb_stone_cobble.png' },
  sounds = pmb_sounds_library.default_stone(),
})