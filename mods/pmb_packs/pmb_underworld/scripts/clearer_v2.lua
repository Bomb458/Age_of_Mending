


local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min



-- minetest.set_mapgen_params("flags", {dungeon = false}, true)

-- replace everything with lava rock to clear caves
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"air", "ignore", "group:solid", "group:liquid"},
  y_min = vmin,
  y_max = vmax,
})


local size = 900
local c = math.floor(math.abs(vmax - vmin)/100)

-- clear the first layer
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "air",
  wherein        = {"group:solid", "group:liquid", "group:stone"},
  y_min = vmin,
  y_max = vmax,
  clust_scarcity  = 1,
  noise_params    = {
    offset = vmax - 100,
    scale = 80,
    spread = {x = size, y = size, z = size},
    seed = 559 + 137,
    octaves = 4,
  },
  np_stratum_thickness = {
    offset = 60,
    scale = 8,
    spread = {x = 100, y = 100, z = 100},
    seed = 89276,
    octaves = 5,
    persistence = 0.2
  },
  biomes = {"underworld"},
})

-- replace everything with lava rock
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_underworld.alt_min,
  y_max = pmb_underworld.alt_max,
})
