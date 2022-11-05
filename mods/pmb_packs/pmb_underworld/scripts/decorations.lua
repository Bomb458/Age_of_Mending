

local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min



local sealevel = pmb_underworld.sea_level
local alt_max = pmb_underworld.alt_max
local alt_min = pmb_underworld.alt_min

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_underworld.get_schematic_path

minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"pmb_underworld:lava_rock"},
  sidelen = 30,
  noise_params = {
    offset = 0,
    scale = 0.01,
    spread = {x = 10, y = 10, z = 10},
    seed = 7,
    octaves = 4,
    persist = 0.1
  },
  biomes = {"underworld"},
  y_min		= sealevel,
  y_max		= alt_max,
  schematic = sch("coral_tree_2"),
  flags = "all_floors, place_center_x, place_center_z",
  rotation = "random",
  place_offset_y = 0
})
