
aom_biomes.register_biome({
  name = 'underworld',

  y_max = aom_underworld.alt_max,
  y_min = aom_underworld.alt_min,
  vertical_blend = 10,

  node_cave_liquid = "air",
  node_dungeon = "aom_stone:obsidian",
  node_dungeon_stair = "aom_stone:obsidian",
  node_dungeon_alt = "aom_stone:obsidian",


  heat_point = 80,
  humidity_point = 83,
}, {"underworld"})


aom_biomes.register_biome({
  name = 'underworld_coral',

  node_cave_liquid = "air",
  node_dungeon = "aom_stone:obsidian",
  node_dungeon_stair = "aom_stone:obsidian",
  node_dungeon_alt = "aom_stone:obsidian",

  y_max = aom_underworld.alt_max,
  y_min = aom_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 42,
  humidity_point = 57,
}, {"underworld", "coral"})

aom_biomes.register_biome({
  name = 'underworld_bridges',

  node_cave_liquid = "air",
  node_dungeon = "aom_stone:obsidian",
  node_dungeon_stair = "aom_stone:obsidian",
  node_dungeon_alt = "aom_stone:obsidian",

  y_max = aom_underworld.alt_max,
  y_min = aom_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 71,
  humidity_point = 32,
}, {"underworld", "bridges"})


-- aom_biomes.register_biome({
--   name = 'underworld_mythril_towers',

--   node_cave_liquid = "air",
--   node_dungeon = "aom_stone:obsidian",
--   node_dungeon_stair = "aom_stone:obsidian",
--   node_dungeon_alt = "aom_stone:obsidian",

--   y_max = aom_underworld.alt_max,
--   y_min = aom_underworld.alt_min,
--   vertical_blend = 10,

--   heat_point = 50,
--   humidity_point = 50,
-- }, {"underworld", "mythfolk"})


aom_biomes.register_biome({
  name = 'underworld_arlior_meadow',

  node_cave_liquid = "air",
  node_dungeon = "aom_stone:obsidian",
  node_dungeon_stair = "aom_stone:obsidian",
  node_dungeon_alt = "aom_stone:obsidian",

  y_max = aom_underworld.alt_max,
  y_min = aom_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 19,
  humidity_point = 28,
}, {"underworld", "arlior"})


aom_biomes.register_biome({
  name = 'underworld_arlior_growth',

  node_cave_liquid = "air",
  node_dungeon = "aom_stone:obsidian",
  node_dungeon_stair = "aom_stone:obsidian",
  node_dungeon_alt = "aom_stone:obsidian",

  y_max = aom_underworld.alt_max,
  y_min = aom_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 18,
  humidity_point = 16,
}, {"underworld", "arlior"})

