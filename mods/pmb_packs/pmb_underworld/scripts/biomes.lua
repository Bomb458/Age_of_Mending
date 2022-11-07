
pmb_biomes.register_biome({
  name = 'underworld',

  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  node_cave_liquid = "air",
  node_dungeon = "pmb_stone:obsidian",
  node_dungeon_stair = "pmb_stone:obsidian",
  node_dungeon_alt = "pmb_stone:obsidian",


  heat_point = 1,
  humidity_point = 2,
}, {"underworld"})


pmb_biomes.register_biome({
  name = 'underworld_coral',

  node_cave_liquid = "air",
  node_dungeon = "pmb_stone:obsidian",
  node_dungeon_stair = "pmb_stone:obsidian",
  node_dungeon_alt = "pmb_stone:obsidian",

  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 40,
  humidity_point = 50,
}, {"underworld", "coral"})

pmb_biomes.register_biome({
  name = 'underworld_bridges',

  node_cave_liquid = "air",
  node_dungeon = "pmb_stone:obsidian",
  node_dungeon_stair = "pmb_stone:obsidian",
  node_dungeon_alt = "pmb_stone:obsidian",

  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 40,
  humidity_point = 20,
}, {"underworld", "bridges"})


-- pmb_biomes.register_biome({
--   name = 'underworld_mythril_towers',

--   node_cave_liquid = "air",
--   node_dungeon = "pmb_stone:obsidian",
--   node_dungeon_stair = "pmb_stone:obsidian",
--   node_dungeon_alt = "pmb_stone:obsidian",

--   y_max = pmb_underworld.alt_max,
--   y_min = pmb_underworld.alt_min,
--   vertical_blend = 10,

--   heat_point = 50,
--   humidity_point = 50,
-- }, {"underworld", "mythfolk"})


pmb_biomes.register_biome({
  name = 'underworld_arlior_meadow',

  node_cave_liquid = "air",
  node_dungeon = "pmb_stone:obsidian",
  node_dungeon_stair = "pmb_stone:obsidian",
  node_dungeon_alt = "pmb_stone:obsidian",

  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 70,
  humidity_point = 70,
}, {"underworld", "arlior"})
