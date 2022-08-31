
local lava_rock_light = 5

minetest.register_node('pmb_underworld:lava_rock', {
  description = "Hot.",
  groups = { item_lava_rock = 1, underworld = 1, oddly_breakable_by_hand = 3, solid = 1, suffocates = 2, fuel = 10 },
  tiles = {"pmb_underworld_lava_rock.png"},
  sounds = pmb_sounds.default_stone(),
  light_source = lava_rock_light,
})

minetest.register_node('pmb_underworld:lava_rock_ceiling', {
  description = "Hot.",
  groups = { item_lava_rock = 1, underworld = 1, oddly_breakable_by_hand = 3, solid = 1, suffocates = 2, fuel = 10 },
  tiles = {"pmb_underworld_lava_rock.png^[colorize:#444466:200"},
  drop = "pmb_underworld:lava_rock",
  sounds = pmb_sounds.default_stone(),
  light_source = lava_rock_light,
})

minetest.register_node('pmb_underworld:lava_rock_topsoil', {
  description = "Hot.",
  groups = { item_lava_rock = 1, underworld = 1, oddly_breakable_by_hand = 3, solid = 1, suffocates = 2, fuel = 10 },
  tiles = {"pmb_underworld_lava_rock.png^[colorize:#446644:200"},
  drop = "pmb_underworld:lava_rock",
  sounds = pmb_sounds.default_stone(),
  light_source = lava_rock_light,
})

minetest.register_node('pmb_underworld:obsidian', {
  description = "Hot.",
  groups = { item_obsidian = 1, underworld = 1, oddly_breakable_by_hand = 3, solid = 1, suffocates = 2, },
  tiles = {"pmb_underworld_obsidian.png"},
  sounds = pmb_sounds.default_stone(),
})

minetest.register_node('pmb_underworld:workaround_node', {
  description = "Hot coals. Ouch.",
  groups = { solid = 0 },
  tiles = {"pmb_underworld_glowrock.png^[colorize:#ffffff:255"},
  sounds = pmb_sounds.default_stone(),
  light_source = 14,
})