
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min


minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:gravel",
  wherein		= {"group:stone", "pmb_soil:dirt"},
  clust_scarcity	= 550,
  clust_num_ores	= 10,
  clust_size	= 5,
  y_min		= alt_min,
  y_max		= alt_max,
  biomes = pmb_biomes.registered,
})
-- minetest.register_ore({
--   ore_type	= "blob",
--   ore		    = "pmb_soil:clay",
--   wherein		= {"pmb_soil:sand"},
--   clust_scarcity	= 6550,
--   clust_num_ores	= 30,
--   clust_size	= 7,
--   y_min		= sealevel - 20,
--   y_max		= sealevel - 1,
--   biomes = pmb_biomes.registered,
-- })
local size = 100
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_soil:clay",
  wherein        = {"pmb_soil:sand", ""},
  y_min = sealevel - 20,
  y_max = sealevel + 0,
  clust_scarcity  = 1,
  noise_params    = {
    offset = sealevel - 20,
    scale = 20,
    spread = {x = size, y = size, z = size},
    seed = 5937,
    octaves = 2,
  },
  np_stratum_thickness = {
    offset = -2,
    scale = 10,
    spread = {x = 10, y = 10, z = 10},
    seed = 900786,
    octaves = 4,
    persistence = 0.2
  },
  stratum_thickness = 20,
  biomes = {},
})



minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_stone:granite",
  wherein		= {"group:stone"},
  clust_scarcity	= 50050,
  clust_num_ores	= 40,
  clust_size	= 20,
  y_min		= alt_min,
  y_max		= alt_max,
  biomes = pmb_biomes.registered,
})
