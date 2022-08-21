
-------------------------------
------------ BIOME ------------
-------------------------------

minetest.register_biome {
  name = 'ocean',

  node_top = 'pmb_nodes_surface:sand',
  depth_top = 1,

  node_filler = 'pmb_nodes_surface:sand',
  depth_filler = 2,

  node_riverbed = 'pmb_nodes_surface:sand',
  depth_riverbed = 3,

  y_max = 1,
  y_min = -100,

  heat_point = 50,
  humidity_point = 70,
}



-------------------------------
--------- DECORATIONS ---------
-------------------------------
