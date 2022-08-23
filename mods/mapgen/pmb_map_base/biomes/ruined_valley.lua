
-------------------------------
------------ BIOME ------------
-------------------------------

pmb_biomes.register_biome({
  name = 'ruined_valley',

  node_top = 'pmb_soil:dirt_with_grass',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = 10,
  y_min = 0,
  vertical_blend = 9,

  heat_point = 32,
  humidity_point = 50,
}, {"light_scrub", "ash", "ruin", "overworld"})

-------------------------------
--------- DECORATIONS ---------
-------------------------------

local sch = pmb_trees.get_schematic_path



-- trees
if true then
  -- oak
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0065,
      spread = {x = 50, y = 200, z = 50},
      seed = 77,
      octaves = 8,
      persistence = 0.7,
      lacunarity = 2.0,
    },
    biomes = {"ruined_valley"},
    y_min = 0,
    y_max = 200,
    schematic = sch("oak_huge_0"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
  })
  -- lots of bunched up trees
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = 0,
      scale = 0.0095,
      spread = {x = 500, y = 200, z = 500},
      seed = 354,
      octaves = 8,
      persistence = 0.7,
      lacunarity = 2.0,
    },
    biomes = {"ruined_valley"},
    y_min = 0,
    y_max = 200,
    schematic = sch("ash_1"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
  })

  -- GIANT ash
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = -0.001,
      scale = 0.0055,
      spread = {x = 100, y = 100, z = 100},
      seed = 28,
      octaves = 8,
      persistence = 0.7,
      lacunarity = 2.0,
    },
    biomes = {"ruined_valley"},
    y_min = 0,
    y_max = 200,
    schematic = sch("ash_0"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
  })


  -- ash
  minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    noise_params = {
      offset = -0.004,
      scale = 0.0075,
      spread = {x = 100, y = 100, z = 100},
      seed = 71,
      octaves = 8,
      persistence = 0.7,
      lacunarity = 2.0,
    },
    biomes = {"ruined_valley"},
    y_min = 0,
    y_max = 200,
    schematic = sch("ash_2"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
  })
end