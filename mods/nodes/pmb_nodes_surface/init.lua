pmb_nodes_surface = {}

minetest.register_node('pmb_nodes_surface:stone', {
  description = 'Stone',
  groups = { oddly_breakable_by_hand = 3 },
  tiles = { 'pmb_surface_stone.png' },
})

minetest.register_node('pmb_nodes_surface:water_source', {
  description = 'Water Source',
  groups = { oddly_breakable_by_hand = 3 },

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

minetest.register_node('pmb_nodes_surface:sand', {
  description = 'Dirt',
  groups = { oddly_breakable_by_hand = 3 },
  tiles = { 'pmb_surface_sand.png' },
})
minetest.register_node('pmb_nodes_surface:dirt', {
  description = 'Dirt',
  groups = { oddly_breakable_by_hand = 3 },
  tiles = { 'pmb_surface_dirt.png' },
})

minetest.register_node('pmb_nodes_surface:dirt_with_grass', {
  description = 'Dirt with Grass',
  groups = { oddly_breakable_by_hand = 3 },
  tiles = {
    'pmb_surface_grass.png',
    'pmb_surface_dirt.png',
    'pmb_surface_grass.png',
  },
})


minetest.register_item(':', {
  type = 'none',
  tool_capabilities = {
    full_punch_interval = 0.5,
    groupcaps = {
      oddly_breakable_by_hand = {
        times = { 0.5, 0.5, 0.5 },
        uses = 0,
        maxlevel = 5,
      },
    },
  }
})


