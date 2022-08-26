


local vmax = pmb_vars.underworld.alt_max
local vmin = pmb_vars.underworld.alt_min


local c = 90
for i=0, c-1 do
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "air",
    wherein        = {"group:solid", "group:liquid"},
    y_min = ((vmax - vmin)/c) * i,
    y_max = ((vmax - vmin)/c) * (i+0.5),
    clust_scarcity  = 1,
    noise_params    = {
      offset = 28,
      scale = 16,
      spread = {x = 6000, y = 1000, z = 6000},
      seed = 559 + i*137,
      octaves = 1,
    },
    stratum_thickness = 4,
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
  clust_scarcity = 90,
  clust_num_ores = 4,
  clust_size     = 2,
})

