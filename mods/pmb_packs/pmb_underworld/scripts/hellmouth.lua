


local vmax = pmb_vars.overworld.sea_level
local vmin = pmb_underworld.alt_max - 200

for i=1, 10 do
  pmb_biomes.register_biome({
    name = 'hellmouth',

    node_top = 'pmb_underworld:lava_rock',
    depth_top = 1,

    node_filler = 'pmb_underworld:lava_rock',
    depth_filler = 50,

    node_riverbed = 'pmb_underworld:lava_rock',
    depth_riverbed = 3,

    -- TODO: more calculated mapgen, less magic numbers
    y_max = vmax + 900,
    y_min = vmin,
    vertical_blend = 10,

    max_pos = {x =  600 + 100, y = vmax + 900, z =  600 + 100},
    min_pos = {x = -600 - 100, y = vmin, z = -600 - 100},

    heat_point = i * 10,
    humidity_point = i * 10,
  }, {"underworld", "overworld"})
end




-- replace everything with lava rock to clear caves
minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"air", "group:solid", "group:liquid"},
  y_min = vmin,
  y_max = pmb_vars.overworld.sea_level,
  biomes = {'hellmouth'}
})


local size = 1300
local c = math.floor(math.abs(vmax - vmin)/150)
local thickness = 30
local craziness = 70
local base_thickness = 100
local scale = 100
-- local i = 1
for i=1, c-2 do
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
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = thickness,
      scale = craziness,
      spread = {x = 100, y = 100, z = 100},
      seed = 8976 + i * 276,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {"hellmouth"},
  })
end
