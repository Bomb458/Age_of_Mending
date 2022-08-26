
minetest.register_node('pmb_underworld:glow_rock', {
  description = "Hot coals. Ouch.",
  groups = { item_glow_rock = 1, oddly_breakable_by_hand = 3, solid = 1, burns = 1, fuel = 600 },
  tiles = {"pmb_underworld_glowrock.png"},
  sounds = pmb_sounds.default_stone(),
  light_source = 10,
})

local adjacent = {
  [0] = { x= 1, y= 0, z= 0 },
  [1] = { x=-1, y= 0, z= 0 },
  [2] = { x= 0, y= 0, z= 1 },
  [3] = { x= 0, y= 0, z=-1 },
  [4] = { x= 0, y= 1, z= 0 },
  [5] = { x= 0, y=-1, z= 0 },
}
function pmb_underworld.glow_rock_move(pos, node)
  local index = math.random(0, #adjacent)
  local new_pos = vector.add(pos, adjacent[index])
  local new_node = minetest.get_node(pos)
end

-- -- spread
-- minetest.register_abm({
--   nodenames = {"pmb_underworld:glow_rock"},
--   neighbours = {"air"},
--   interval = 1.0,
--   chance = 5,
--   action = pmb_underworld.glow_rock_move,
-- })


local level = tonumber(minetest.settings:get("light_level")) or 4


