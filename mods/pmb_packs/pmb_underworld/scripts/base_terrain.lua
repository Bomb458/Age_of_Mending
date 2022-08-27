
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:glow_rock",   -- pmb_underworld:glow_rock -- pmb_underworld:obsidian
  wherein        = {"group:solid", "group:liquid", "group:stone"},
  y_min = vmin,
  y_max = vmax,
  clust_scarcity  = 1,
  noise_params    = {
    offset = vmin + vmax / 2,
    scale = 600,
    spread = {x = size, y = size, z = size},
    seed = 232,
    octaves = 5,
  },
  np_stratum_thickness = {
    offset = -500,
    scale = 700,
    spread = {x = 100, y = 100, z = 100},
    seed = 3242,
    octaves = 3,
    persistence = 0.7
  },
  stratum_thickness = 20,
  biomes = {},
})


-- add lava (not really)
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:glow_rock",
  wherein        = {"air"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_min + 100,
})