

local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min


local size = 200
local c = math.floor(math.abs(vmax - vmin)/100)
local thickness = -590
local craziness = 500
-- local i = 1
for i=1, c do
  -- add some back in
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_underworld:workaround_node",
    wherein        = {"pmb_underworld:lava_rock_topsoil"},
    y_min = vmin,
    y_max = vmax,
    biomes = {"underworld_blue"},
  })
  local sizeash = 20
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_underworld:ash",
    wherein        = {"pmb_underworld:lava_rock_topsoil"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + vmax / 2,
      scale = 900,
      spread = {x = sizeash, y = sizeash, z = sizeash},
      seed = 78686,
      octaves = 5,
    },
    np_stratum_thickness = {
      offset = -200,
      scale = 700,
      spread = {x = 100, y = 100, z = 100},
      seed = 325,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {},
  })
end

minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"pmb_underworld:workaround_node"},
  y_min = vmin,
  y_max = vmax,
})
