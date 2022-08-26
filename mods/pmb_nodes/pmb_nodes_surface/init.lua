pmb_nodes_surface = {}

minetest.register_node('pmb_nodes_surface:water_source', {
  description = 'Water Source',
  groups = { water_source = 1, oddly_breakable_by_hand = 3, liquid = 1, water = 1, flowing = 0 },

  tiles = { {
      name = 'pmb_surface_water.png',
      backface_culling = false,
  } },
  use_texture_alpha = 'blend',
  drawtype = 'liquid',
  paramtype = 'light',
  waving = 3,

  walkable = false,
  liquid_move_physics = true,
  move_resistance = 1,
  pointable = false,
  diggable = false,
  buildable_to = false,
})

minetest.register_node('pmb_nodes_surface:river_water_source', {
  description = 'Water Source',
  groups = { water_source = 1, oddly_breakable_by_hand = 3, liquid = 1, water = 1, flowing = 0 },

  tiles = { {
      name = 'pmb_surface_water.png^[colorize:#aaffffbb:255',
      backface_culling = false,
  } },
  use_texture_alpha = 'blend',
  drawtype = 'liquid',
  paramtype = 'light',
  waving = 3,

  walkable = false,
  liquid_move_physics = true,
  move_resistance = 1,
  pointable = false,
  diggable = false,
  buildable_to = false,
})

-- minetest.register_node('pmb_nodes_surface:stone', {
--   description = 'Stone',
--   groups = { oddly_breakable_by_hand = 3 },
--   tiles = { 'pmb_surface_stone.png' },
-- })
