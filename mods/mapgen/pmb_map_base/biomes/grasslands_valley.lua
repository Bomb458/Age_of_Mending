
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

-------------------------------
------------ BIOME ------------
-------------------------------

pmb_biomes.register_biome({
  name = 'grasslands_valley',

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

  heat_point = 52,
  humidity_point = 50,
}, {"field", "overworld", "clearing"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_sch.get_schematic_path

-- minetest.place_schematic(pos, schematic_path, "random", nil, false)

-- sparse trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.0001,
  biomes = {"grasslands_valley"},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})

-- sparse trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.001,
  biomes = {"grasslands_valley"},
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
  fill_ratio = 0.002,
  biomes = {"grasslands_valley"},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_bush_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.0002,
  biomes = {"grasslands_valley"},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_2"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.0002,
  biomes = {"grasslands_valley"},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_1"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})
-- huge oak
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.0002,
  biomes = {"grasslands_valley"},
  y_max = alt_max,
  y_min = sealevel,
  schematic = sch("tree_oak_huge_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})