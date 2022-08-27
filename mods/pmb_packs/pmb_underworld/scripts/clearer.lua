


local vmax = pmb_vars.underworld.alt_max
local vmin = pmb_vars.underworld.alt_min

minetest.set_gen_notify({dungeon = false})

-- replace everything with lava rock to clear caves
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"air"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
})


minetest.register_ore({
  ore_type       = "stratum",
  ore            = "air",
  wherein        = {"group:solid", "group:liquid"},
  y_min = -10,
  y_max = -7,
})

local size = 380
local c = 10
local thickness = 20
local craziness = 30
-- local i = 1
for i=0, c do
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "air",
    wherein        = {"group:solid", "group:liquid", "group:stone"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + ((vmax - vmin) * i / c) + 100,
      scale = 30,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = math.abs(vmax - vmin) / c - thickness,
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

-- replace everything with lava rock
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
})

minetest.register_ore({
  ore_type       = "scatter",
  ore            = "pmb_underworld:glow_rock",
  wherein        = {"group:solid", "group:liquid"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
  clust_scarcity = 400,
  clust_num_ores = 4,
  clust_size     = 2,
})
