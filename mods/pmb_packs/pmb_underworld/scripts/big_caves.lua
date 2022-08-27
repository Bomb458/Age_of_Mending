

-- this makes huge, interconnecting caves rather than strata of hellscape
local vmax = pmb_vars.underworld.alt_max
local vmin = pmb_vars.underworld.alt_min


-- replace everything with lava rock
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"air"},
  y_min = pmb_vars.underworld.alt_min,
  y_max = pmb_vars.underworld.alt_max,
})


local size = 380
local c = 10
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
      scale = 10,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = -30,
      scale = 90,
      spread = {x = 100, y = 100, z = 100},
      seed = 19 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
end




-- huge "synapse" style cave bridges
local size = 380
local c = 10
local thickness = 10
local normal = 60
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
      scale = 10,
      spread = {x = size, y = size, z = size},
      seed = 559 + i*137,
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = normal - thickness,
      scale = normal,
      spread = {x = 100, y = 100, z = 100},
      seed = 19 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
end