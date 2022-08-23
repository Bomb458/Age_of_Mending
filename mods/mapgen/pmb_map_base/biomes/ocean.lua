
-------------------------------
------------ BIOME ------------
-------------------------------

pmb_biomes.register_biome({
  name = 'ocean',

  node_top = 'pmb_soil:sand',
  depth_top = 1,

  node_filler = 'pmb_soil:sand',
  depth_filler = 2,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  y_max = 1,
  y_min = -100,

  heat_point = 50,
  humidity_point = 70,
}, {"ocean", "water", "overworld"})



-------------------------------
--------- DECORATIONS ---------
-------------------------------
