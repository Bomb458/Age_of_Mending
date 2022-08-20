local modpath = minetest.get_modpath('pmb_surface')
dofile(modpath ..'/nodes.lua')

pmb_surface = {}

minetest.register_alias('mapgen_stone', 'pmb_surface:stone')
minetest.register_alias('mapgen_water_source', 'pmb_surface:water_source')
minetest.register_alias('mapgen_river_water_source', 'pmb_surface:river_water_source')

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

minetest.register_biome {
  name = 'ocean',

  node_top = 'pmb_surface:sand',
  depth_top = 1,

  node_filler = 'pmb_surface:sand',
  depth_filler = 2,

  node_riverbed = 'pmb_surface:sand',
  depth_riverbed = 3,

  y_max = 1,
  y_min = -100,

  heat_point = 50,
  humidity_point = 70,
}

minetest.register_biome{
  name = 'grasslands',

  node_top = 'pmb_surface:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_surface:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_surface:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = 1000,
  y_min = 0,
  vertical_blend = 1,

  heat_point = 50,
  humidity_point = 50,
}
