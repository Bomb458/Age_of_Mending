




minetest.register_node('pmb_stone:stone', {
  description = 'Stone',
  groups = { oddly_breakable_by_hand = 3, stone = 1, block_stone = 1 },
  tiles = { 'pmb_stone_stone.png' },
})
-- minetest.register_node('pmb_stone:granite', {
--   description = 'Granite',
--   groups = { oddly_breakable_by_hand = 3, stone = 1, block_granite = 1 },
--   tiles = { 'pmb_stone_granite.png' },
-- })
minetest.register_node('pmb_stone:cobble', {
  description = 'Cobbled Stone',
  groups = { oddly_breakable_by_hand = 3, stone = 1, block_cobble = 1 },
  tiles = { 'pmb_stone_cobble.png' },
})