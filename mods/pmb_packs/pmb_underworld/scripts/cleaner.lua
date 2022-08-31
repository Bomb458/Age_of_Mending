

local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min


minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"pmb_underworld:workaround_node", "pmb_underworld:lava_rock_ceiling", "pmb_underworld:lava_rock_topsoil"},
  y_min = vmin,
  y_max = vmax + 300,
})
