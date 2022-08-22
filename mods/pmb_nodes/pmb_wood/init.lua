
pmb_wood = {}

local planks_per_log = 4
function pmb_wood.register_planks(name, tiles)
  local node_name = string.lower(name)
  minetest.register_node('pmb_wood:' .. node_name .. '_planks', {
    description = name .. ' planks',
    groups = { oddly_breakable_by_hand = 3, solid = 1, wood = 1, ["item_"..name.."_planks"] = 1, planks = 1, flammable = 1 },
    tiles = tiles,
    sounds = pmb_sounds_library.default_wood(),
  })
  minetest.register_craft({
    output = 'pmb_wood:' .. node_name .. '_planks ' .. planks_per_log,
    recipe = {
      {'pmb_wood:' .. node_name .. '_log'},
    },
  })
end

function pmb_wood.register_log(name, tiles)
  local node_name = string.lower(name)
  minetest.register_node('pmb_wood:' .. node_name .. '_log', {
    description = name .. ' log',
    groups = { oddly_breakable_by_hand = 3, solid = 1, wood = 1, ["item_"..name.."_log"] = 1, wood_log = 1, flammable = 1 },
    tiles = tiles,
    sounds = pmb_sounds_library.default_wood(),
  })
end

function pmb_wood.register_leaves(name, tiles, tiles_simple)
  local node_name = string.lower(name)
  minetest.register_node('pmb_wood:' .. node_name .. '_leaves', {
    description = name .. ' leaves',
    drawtype = "allfaces_optional",
    waving = 1,
    tiles = tiles,
    special_tiles = tiles_simple,
    paramtype = "light",
    groups = { oddly_breakable_by_hand = 3, solid = 1, leaves = 1, leaf_decay = 1, ["item_"..name.."_leaves"] = 1, flammable = 1 },
    is_ground_content = false,
    drop = {
      max_items = 1,
      items = {
        {
        	items = {'pmb_wood:' .. node_name .. '_leaves'}, -- #TODO add saplings
        	rarity = 30,
        },
        -- {
        --   items = {'pmb_wood:' .. node_name .. '_leaves'},
        -- },
      },
    },
    sounds = pmb_sounds_library.default(), -- #TODO add leaf sounds
  })
end

pmb_wood.register_log("Ash", {'pmb_wood_ash_log_top.png', 'pmb_wood_ash_log_top.png', 'pmb_wood_ash_log_side.png'})
pmb_wood.register_log("Oak", {'pmb_wood_oak_log_top.png', 'pmb_wood_oak_log_top.png', 'pmb_wood_oak_log_side.png'})
pmb_wood.register_leaves("Ash", {'pmb_wood_ash_leaves.png'}, {'pmb_wood_ash_leaves_opaque.png'})
pmb_wood.register_leaves("Oak", {'pmb_wood_oak_leaves.png'}, {'pmb_wood_oak_leaves_opaque.png'})
pmb_wood.register_planks("Ash", {'pmb_wood_ash_planks.png'})
pmb_wood.register_planks("Oak", {'pmb_wood_oak_planks.png'})
