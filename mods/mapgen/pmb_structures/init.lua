

local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_structures = {}

function pmb_structures.get_schematic_path(name)
  return (mod_path .. DIR_DELIM .. "schematics" .. DIR_DELIM .. "pmb_" .. name .. ".mts")
end

local sch = pmb_structures.get_schematic_path

-- house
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
  biomes = pmb_biomes.clearing,
  y_min = 0,
  y_max = 200,
  schematic = sch("house_oak_overgrown_0"),
  flags = "place_center_x, place_center_z, force_placement",
  rotation = "random",
  place_offset_y = -6
})




-- ruins
local ruins_chance_mult = 0.1
if true then
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0008 * ruins_chance_mult,
      spread = {x = 1, y = 1, z = 1},
      seed = 87,
      octaves = 2,
      persist = 0,
      lacunarity = 1,
    },
    biomes = pmb_biomes.ruin,
    y_min = 0,
    y_max = 200,
    schematic = sch("ruin_bridge_0"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
    place_offset_y = -8
  })
  -- ruined house 2
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0008 * ruins_chance_mult,
      spread = {x = 1, y = 1, z = 1},
      seed = 87,
      octaves = 2,
      persist = 0,
      lacunarity = 1,
    },
    biomes = pmb_biomes.ruin,
    y_min = 0,
    y_max = 200,
    schematic = sch("ruin_house_1"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -7
  })
  -- ruins
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0008 * ruins_chance_mult,
      spread = {x = 1, y = 1, z = 1},
      seed = 67,
      octaves = 2,
      persist = 0,
      lacunarity = 1,
    },
    biomes = pmb_biomes.ruin,
    y_min = 0,
    y_max = 200,
    schematic = sch("ruin_overgrown_bridge_0"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -7
  })
  -- ruins
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0008 * ruins_chance_mult,
      spread = {x = 1, y = 1, z = 1},
      seed = 99,
      octaves = 2,
      persist = 0,
      lacunarity = 1,
    },
    biomes = pmb_biomes.ruin,
    y_min = 0,
    y_max = 200,
    schematic = sch("ruin_house_0"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -6
  })
end