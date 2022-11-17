
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

-------------------------------
------------ BIOME ------------
-------------------------------

local this_biome = 'ash_forest_dense'

pmb_biomes.register_biome({
  name = this_biome,

  node_top = 'pmb_soil:forest_dirt',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = sealevel + 120,
  y_min = sealevel,
  vertical_blend = 1,

  heat_point = 35,
  humidity_point = 50,
}, {"forest", "ash", "overworld"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_sch.get_schematic_path



-- FOREST GRASS
minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:forest_grass",
  wherein		= {"pmb_soil:forest_dirt"},
  clust_scarcity	= 1250,
  clust_num_ores	= 5,
  clust_size	= 13,
  y_max = alt_max,
  y_min = sealevel,
  biomes = {this_biome},
})

-- FOREST GRASS
minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:forest_dirt",
  wherein		= {"pmb_soil:forest_grass"},
  clust_scarcity	= 50,
  clust_num_ores	= 5,
  clust_size	= 3,
  y_max = alt_max,
  y_min = sealevel,
  biomes = {this_biome},
})





-- GIANT ash
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.009,
    scale = 0.009,
    spread = {x = 10, y = 10, z = 10},
    seed = 64758,
    octaves = 3,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})


minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.02,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_3"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})


minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.006,
    scale = 0.005,
    spread = {x = 10, y = 10, z = 10},
    seed = 543,
    octaves = 3,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_2"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})

minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.009,
    scale = 0.009,
    spread = {x = 10, y = 10, z = 10},
    seed = 765,
    octaves = 3,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_1"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})

minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.006,
    scale = 0.007,
    spread = {x = 10, y = 10, z = 10},
    seed = 64758,
    octaves = 3,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_3"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})

-- HUGE ASH
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = 0.004,
    scale = 0.004,
    spread = {x = 10, y = 10, z = 10},
    seed = 4535,
    octaves = 3,
    persistence = 0.2,
    lacunarity = 2.0,
  },
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_huge_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- oaks
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.002,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_bush_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
  place_offset_y = -0
})



minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:dirt_with_grass"},
  sidelen = 80,
  fill_ratio = 0.06,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_bush_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
  place_offset_y = 1,
})
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_soil:dirt_with_grass"},
  sidelen = 80,
  fill_ratio = 0.06,
  biomes = {this_biome},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_ash_bush_1"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
  place_offset_y = 1,
})

