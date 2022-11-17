
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

-------------------------------
------------ BIOME ------------
-------------------------------

local this_biome = 'oak_forest'

pmb_biomes.register_biome({
  name = this_biome,

  node_top = 'pmb_soil:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = alt_max,
  y_min = sealevel,
  vertical_blend = 1,

  heat_point = 45,
  humidity_point = 62,
}, {"forest", "oak", "overworld", "mushrooms"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_sch.get_schematic_path


-- FOREST GRASS
minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:forest_dirt",
  wherein		= {"pmb_soil:dirt_with_grass"},
  clust_scarcity	= 200,
  clust_num_ores	= 6,
  clust_size	= 7,
  noise_params = {
    offset = -0.05,
    scale = 1,
    spread = {x = 80, y = 80, z = 80},
    seed = 64758,
    octaves = 2,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  y_max = alt_max,
  y_min = sealevel,
  biomes = {this_biome},
})

-- FOREST GRASS
minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:forest_grass",
  wherein		= {"pmb_soil:forest_dirt"},
  clust_scarcity	= 200,
  clust_num_ores	= 6,
  clust_size	= 5,
  noise_params = {
    offset = -0.05,
    scale = 1,
    spread = {x = 80, y = 80, z = 80},
    seed = 6534,
    octaves = 2,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  y_max = alt_max,
  y_min = sealevel,
  biomes = {this_biome},
})

-- sparse trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:forest_dirt"},
  sidelen = 80,
  fill_ratio = 0.02,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})

-- sparse trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:forest_dirt"},
  sidelen = 80,
  fill_ratio = 0.02,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_2"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- bushes in large sparse clumps
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.001,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_bush_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:forest_dirt"},
  sidelen = 80,
  fill_ratio = 0.004,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_2"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:forest_dirt"},
  sidelen = 80,
  fill_ratio = 0.002,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_1"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:forest_dirt"},
  sidelen = 80,
  fill_ratio = 0.003,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
