
pmb_wood = {}

local planks_per_log = 4
function pmb_wood.register_planks(name, tiles)
  minetest.register_node('pmb_wood:' .. name .. '_planks', {
    description = 'Wood planks',
    groups = { oddly_breakable_by_hand = 3, wood = 1, ["block_"..name.."_planks"] = 1, planks = 1, flamable = 1 },
    tiles = tiles,
    sounds = pmb_sounds_library.default_wood(),
  })
  minetest.register_craft({
    output = 'pmb_wood:' .. name .. '_planks ' .. planks_per_log,
    recipe = {
      {'pmb_wood:' .. name .. '_log'},
    },
  })
end

function pmb_wood.register_log(name, tiles)
  minetest.register_node('pmb_wood:' .. name .. '_log', {
    description = 'Wood log',
    groups = { oddly_breakable_by_hand = 3, wood = 1, ["block_"..name.."_log"] = 1, wood_log = 1, flamable = 1 },
    tiles = tiles,
    sounds = pmb_sounds_library.default_wood(),
  })
end

function pmb_wood.register_leaves(name, tiles, tiles_simple)
  minetest.register_node('pmb_wood:' .. name .. '_leaves', {
    description = 'Leaves',
    drawtype = "allfaces_optional",
    waving = 1,
    tiles = tiles,
    special_tiles = tiles_simple,
    paramtype = "light",
    groups = { oddly_breakable_by_hand = 3, leaves = 1, ["block_"..name.."_leaves"] = 1, flamable = 1 },
    is_ground_content = false,
    drop = {
      max_items = 1,
      items = {
        {
        	items = {'pmb_wood:' .. name .. '_leaves'}, -- #TODO add saplings
        	rarity = 30,
        },
        {
          items = {'pmb_wood:' .. name .. '_leaves'},
        },
      },
    },
    sounds = pmb_sounds_library.default(), -- #TODO add leaf sounds
  })
end

pmb_wood.register_log("ash", {'pmb_wood_ash_log_top.png', 'pmb_wood_ash_log_top.png', 'pmb_wood_ash_log_side.png'})
pmb_wood.register_log("oak", {'pmb_wood_oak_log_top.png', 'pmb_wood_oak_log_top.png', 'pmb_wood_oak_log_side.png'})
pmb_wood.register_leaves("ash", {'pmb_wood_ash_leaves.png'}, {'pmb_wood_ash_leaves_opaque.png'})
pmb_wood.register_leaves("oak", {'pmb_wood_oak_leaves.png'}, {'pmb_wood_oak_leaves_opaque.png'})
pmb_wood.register_planks("ash", {'pmb_wood_ash_planks.png'})
pmb_wood.register_planks("oak", {'pmb_wood_oak_planks.png'})
