


local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min



-- minetest.set_mapgen_params("flags", {dungeon = false}, true)

-- replace everything with lava rock to clear caves
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"air", "group:solid", "group:liquid"},
  y_min = vmin,
  y_max = vmax,
})

-- replace everything with lava rock
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_underworld.alt_min,
  y_max = pmb_underworld.alt_max,
})


local size = 1300
local c = math.floor(math.abs(vmax - vmin)/120)
local thickness = 30
local craziness = 20
local base_thickness = 100
local scale = 100
-- local i = 1
for i=0, c-2 do
  ---------------------------------------------------------
  -- caverns
  ---------------------------------------------------------
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "air",
    wherein        = {"group:solid", "group:liquid", "group:stone"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + ((vmax - vmin) * i / c) + base_thickness,
      scale = scale,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5 + (i<=1 and 2 or 0),
    },
    np_stratum_thickness = {
      offset = thickness + ((i<=1 and 30) or 0),
      scale = craziness,
      spread = {x = 100, y = 100, z = 100},
      seed = 8976 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
  ---------------------------------------------------------
  -- ceiling
  ---------------------------------------------------------
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_underworld:lava_rock_ceiling",
    wherein        = {"group:solid", "group:liquid", "group:stone"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + ((vmax - vmin) * i / c) + base_thickness + pmb_underworld.ceiling,
      scale = scale,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5 + (i<=1 and 2 or 0),
    },
    np_stratum_thickness = {
      offset = thickness + ((i<=1 and 30) or 0),
      scale = craziness,
      spread = {x = 100, y = 100, z = 100},
      seed = 8976 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
  ---------------------------------------------------------
  -- floor
  ---------------------------------------------------------
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_underworld:lava_rock_topsoil",
    wherein        = {"group:solid", "group:liquid", "group:stone"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + ((vmax - vmin) * i / c) + base_thickness - pmb_underworld.topsoil,
      scale = scale,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5 + (i<=1 and 2 or 0),
    },
    np_stratum_thickness = {
      offset = thickness + 5 + ((i<=1 and 30) or 0),
      scale = craziness,
      spread = {x = 100, y = 100, z = 100},
      seed = 8976 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
end
