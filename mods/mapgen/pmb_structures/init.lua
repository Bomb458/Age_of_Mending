

local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_structures = {}

function pmb_structures.get_schematic_path(name)
  return (mod_path .. DIR_DELIM .. "schematics" .. DIR_DELIM .. "pmb_" .. name .. ".mts")
end

local sch = pmb_structures.get_schematic_path

-- lots of bunched up trees
minetest.register_decoration({
  deco_type = "schematic",
  place_on = {"group:soil"},
  sidelen = 80,
  fill_ratio = 0.000006,
  -- noise_params = {
  --   offset = 0,
  --   scale = 0.00008,
  --   spread = {x = 1, y = 1, z = 1},
  --   seed = 68680,
  --   octaves = 2,
  --   persist = 0,
  --   lacunarity = 1,
  -- },
  biomes = pmb_biomes.overworld,
  y_min = 0,
  y_max = 200,
  schematic = sch("house_oak_overgrown_0"),
  flags = "place_center_x, place_center_z, force_placement",
  rotation = "random",
  place_offset_y = -6
})