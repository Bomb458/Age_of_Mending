
-------------------------------
------------ BIOME ------------
-------------------------------

pmb_biomes.register_biome({
  name = 'oak_forest',

  node_top = 'pmb_soil:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = 1000,
  y_min = 0,
  vertical_blend = 1,

  heat_point = 45,
  humidity_point = 60,
}, {"forest", "oak", "overworld"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_trees.get_schematic_path


-- lots of bunched up trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.01,
    scale = 0.01,
    spread = {x = 150, y = 150, z = 150},
    seed = 96,
    octaves = 2,
    persist = 0.1
  },
  biomes = {"oak_forest"},
  y_min = 0,
  y_max = 200,
  schematic = sch("oak_2"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- lots of bunched up trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.01,
    scale = 0.01,
    spread = {x = 150, y = 150, z = 150},
    seed = 7,
    octaves = 2,
    persist = 0.1
  },
  biomes = {"oak_forest"},
  y_min = 0,
  y_max = 200,
  schematic = sch("oak_1"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})


-- bushes in large sparse clumps
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = -0.001,
    scale = 0.02,
    spread = {x = 250, y = 250, z = 250},
    seed = 3,
    octaves = 3,
    persist = 0.6
  },
  biomes = {"grasslands", "oak_forest"},
  y_min = 0,
  y_max = 200,
  schematic = sch("oak_bush_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
