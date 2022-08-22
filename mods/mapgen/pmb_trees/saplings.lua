

pmb_trees.grow_tree = {}

pmb_trees.schematics = {}

function pmb_trees.register_sapling(name)
  local node_name = string.lower(name)
  pmb_trees.grow_tree[node_name] = pmb_trees.grow_tree[node_name] or function() return nil end

  minetest.register_node(("pmb_trees:" .. node_name .. "_sapling"), {
    description = name .. " sapling",
    drawtype = "plantlike",
    waving = 1,
    visual_scale = 1.0,
    tiles = {"pmb_sapling_" .. node_name .. ".png"},
    inventory_image = "pmb_sapling_" .. node_name .. ".png",
    wield_image = "pmb_sapling_" .. node_name .. ".png",
    paramtype = "light",
    sunlight_propagates = true,
    walkable = false,
    buildable_to = true,
    groups = { oddly_breakable_by_hand = 3, instant_break = 1 },
    -- drop = {"pmb_trees:" .. node_name .. "_sapling"},
    -- sounds = {},
    selection_box = {
      type = "fixed",
      fixed = {-5/16, -8/16, -5/16, 5/16, 1/16, 5/16},
    },
    is_ground_content = true,
    _tree_grow = function (pos, node)
      if type(pmb_trees.grow_tree[name]) == "function" then
        pmb_trees.grow_tree[name](pos, node)
      end
    end,
    on_rightclick = function (pos, node)
      pmb_trees.grow_tree[node_name](pos, node)
    end
  })
end

pmb_trees.register_sapling("Oak")


-- schematics and growing trees
local sch = pmb_trees.get_schematic_path

function pmb_trees.register_tree_schematic(kind, name)
  pmb_trees.schematics[kind] = pmb_trees.schematics[kind] or {}
  pmb_trees.schematics[kind][#pmb_trees.schematics[kind]+1] = sch(name)
end

-- OAK
pmb_trees.register_tree_schematic("oak", "oak_0")
pmb_trees.register_tree_schematic("oak", "oak_1")
pmb_trees.register_tree_schematic("oak", "oak_2")

-- ASH
pmb_trees.register_tree_schematic("ash", "ash_0")
pmb_trees.register_tree_schematic("ash", "ash_1")

function pmb_trees.grow_tree.oak(pos, node)
  local variant = math.random(0, #pmb_trees.schematics.oak)
  variant = pmb_trees.schematics.oak[variant]
  minetest.set_node(pos, {name = "air"})
  minetest.place_schematic(pos, variant, "random", nil, false, {place_center_x=true, place_center_z=true})
end