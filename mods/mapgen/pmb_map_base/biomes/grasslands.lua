
-------------------------------
------------ BIOME ------------
-------------------------------

minetest.register_biome {
  name = 'grasslands',

  node_top = 'pmb_nodes_surface:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_nodes_surface:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_nodes_surface:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = 1000,
  y_min = 0,
  vertical_blend = 1,

  heat_point = 50,
  humidity_point = 50,
}

-------------------------------
--------- DECORATIONS ---------
-------------------------------
