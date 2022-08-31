
pmb_biomes.register_biome({
  name = 'underworld',

  node_top = 'pmb_soil:forest_dirt',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  -- TODO: more calculated mapgen, less magic numbers
  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  node_cave_liquid = "air",
  node_dungeon = "pmb_underworld:obsidian",
  node_dungeon_stair = "pmb_underworld:obsidian",
  node_dungeon_alt = "pmb_underworld:obsidian",


  heat_point = 1,
  humidity_point = 2,
}, {"underworld"})


pmb_biomes.register_biome({
  name = 'underworld_blue',

  node_top = 'pmb_soil:forest_dirt',
  depth_top = 1,

  node_filler = 'pmb_soil:dirt',
  depth_filler = 5,

  node_riverbed = 'pmb_soil:sand',
  depth_riverbed = 3,

  node_cave_liquid = "air",
  node_dungeon = "pmb_underworld:obsidian",
  node_dungeon_stair = "pmb_underworld:obsidian",
  node_dungeon_alt = "pmb_underworld:obsidian",

  -- TODO: more calculated mapgen, less magic numbers
  y_max = pmb_underworld.alt_max,
  y_min = pmb_underworld.alt_min,
  vertical_blend = 10,

  heat_point = 1,
  humidity_point = 1,
}, {"underworld"})
