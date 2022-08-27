


local vmax = pmb_vars.underworld.alt_max
local vmin = pmb_vars.underworld.alt_min




minetest.register_ore({
  ore_type       = "stratum",
  ore            = "air",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_vars.underworld.alt_max-10,
  y_max = pmb_vars.underworld.alt_max-7,
})


minetest.register_ore({
  ore_type       = "stratum",
  ore            = "air",
  wherein        = {"group:solid", "group:liquid"},
  y_min = -10,
  y_max = -7,
})

local size = 380
local c = 1
local i = 1
-- for i=0, c-1 do
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "air",
    wherein        = {"group:solid", "group:liquid", "group:stone"},
    y_min = vmax - 300,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmax - 200,
      scale = 1,
      spread = {x = size * c, y = size * c, z = size * c},
      seed = 559 + i*137,
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = 50,
      scale = 100,
      spread = {x = 100, y = 100, z = 100},
      seed = 19,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
-- end



-- replace everything with lava rock
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
})

-- minetest.register_ore({
--   ore_type        = "stratum",
--   ore             = "pmb_underworld:glow_rock",
--   wherein         = {"group:solid", "group:liquid", "air"},
--   clust_scarcity  = 1,
--   y_min = 0,
--   y_max = 130,
--   noise_params    = {
--     offset = 45,
--     scale = 34,
--     spread = {x = 128, y = 128, z = 128},
--     seed = 90122,
--     octaves = 2,
--   },
--   stratum_thickness = 40,
--   biomes = {},
-- })

minetest.register_ore({
  ore_type       = "scatter",
  ore            = "pmb_underworld:glow_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
  clust_scarcity = 90,
  clust_num_ores = 4,
  clust_size     = 2,
})

