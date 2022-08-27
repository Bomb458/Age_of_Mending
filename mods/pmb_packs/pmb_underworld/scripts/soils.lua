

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
end

minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"pmb_underworld:workaround_node"},
  y_min = vmin,
  y_max = vmax,
})
