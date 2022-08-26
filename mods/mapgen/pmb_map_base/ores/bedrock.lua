
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

local function make_bedrock_layer(height, direction)
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_stone:bedrock",
    wherein        = {"group:solid", "air"},
    y_min = sealevel + height,
    y_max = sealevel + height,
  })
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_stone:bedrock",
    wherein        = {"group:solid", "air"},
    y_min = sealevel + height,
    y_max = sealevel + height,
  })
end

-- make_bedrock_layer(100, -1)