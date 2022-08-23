

pmb_stone = {}


minetest.register_node('pmb_stone:stone', {
  description = 'Stone',
  groups = { item_stone = 1, solid = 1, oddly_breakable_by_hand = 3, stone = 1,  silk_touchable = 1 },
  tiles = { 'pmb_stone_stone.png' },
  drop = 'pmb_stone:cobble',
  sounds = pmb_sounds_library.default_stone(),
})
minetest.register_node('pmb_stone:granite', {
  description = 'Granite',
  groups = { item_granite = 1, solid = 1, oddly_breakable_by_hand = 3,  stone = 1,  },
  tiles = { 'pmb_stone_granite.png' },
})
minetest.register_node('pmb_stone:cobble', {
  description = 'Cobbled Stone',
  groups = { item_cobble = 1, solid = 1, oddly_breakable_by_hand = 3,  stone = 1,  },
  tiles = { 'pmb_stone_cobble.png' },
  sounds = pmb_sounds_library.default_stone(),
})


-- SLABS
function pmb_stone.on_place_slab(pos, placer, itemstack, pointed_thing)
  if placer:is_player() and player_info[placer:get_player_name()] and player_info[placer:get_player_name()].ctrl.sneak then
    pmb_util.rotate_and_place_from(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = false, vflip = true})
  else
    pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = true, vflip = true})
  end
end

local slab_box = {
  -8/16,  -8/16, -8/16,
   8/16,   0,     8/16
}
local slab_per_planks = 6
function pmb_stone.register_slab(name, tiles)
  local node_name = string.lower(name)
  minetest.register_node('pmb_stone:' .. node_name .. '_slab', {
    description = "A single " .. name .. ' slab',
    groups = { oddly_breakable_by_hand = 3, solid = 1, wood = 1, ["item_"..name.."_slab"] = 1, slab = 1, flammable = 1 },
    drawtype = "nodebox",
    paramtype = "light",
    sunlight_propagates = false,
    paramtype2 = "facedir",
    node_box = {
      type = "fixed",
      fixed = slab_box,
    },
    tiles = tiles,
    sounds = pmb_sounds_library.default(),
    after_place_node = pmb_stone.on_place_slab,
  })
  minetest.register_craft({
    output = 'pmb_stone:' .. node_name .. '_slab ' .. slab_per_planks,
    recipe = {
      {'pmb_stone:' .. node_name .. '', 'pmb_stone:' .. node_name .. '', 'pmb_stone:' .. node_name .. ''},
    },
  })
end

pmb_stone.register_slab("Stone", {"pmb_stone_stone.png"})
pmb_stone.register_slab("Cobble", {"pmb_stone_cobble.png"})
pmb_stone.register_slab("Granite", {"pmb_stone_granite.png"})