
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

-------------------------------
------------ BIOME ------------
-------------------------------

local this_biome = 'beach_bridges'

pmb_biomes.register_biome({
  name = this_biome,

  node_top = 'pmb_soil:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = sealevel + 1,
  y_min = sealevel - 4,
  vertical_blend = 1,

  heat_point = 70,
  humidity_point = 70,
}, {"beach", "overworld", "civilisation"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_sch.get_schematic_path

-- sparse trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  noise_params = {
    offset = -0.002,
    scale = 0.001,
    spread = {x = 200, y = 200, z = 200},
    seed = 364,
    octaves = 2,
    persist = 0.6
  },
  biomes = {this_biome},
  y_max = sealevel,
  y_min = sealevel + 1,
  schematic = sch("tree_oak_huge_0"),
  flags = "place_center_x, place_center_z",
  rotation = "random",
})