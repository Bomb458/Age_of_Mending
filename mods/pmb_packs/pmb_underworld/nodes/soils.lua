
local lava_rock_light = 5

minetest.register_node('pmb_underworld:ash', {
  description = "Ash",
  groups = { item_underworld_ash = 1, underworld = 1, oddly_breakable_by_hand = 3, crumbly = 1, falling_node = 1, solid = 1, suffocates = 2, fuel = 10 },
  tiles = {"pmb_underworld_ash.png"},
  sounds = pmb_sounds.default_soil(),
  light_source = lava_rock_light,
})

