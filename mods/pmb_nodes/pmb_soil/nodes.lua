local mod_name = minetest.get_current_modname()
local S = minetest.get_translator(mod_name)

minetest.register_node('pmb_soil:sand', {
  description = pmb_util.desc(S("Sand"), "grey"),
  groups = { full_solid = 1, nature = 1, item_sand = 1, sand = 1, solid = 1, suffocates = 2,
            oddly_breakable_by_hand = 2, crumbly = 1, falling_node = 1, },
  tiles = { 'pmb_sand.png' },
  sounds = pmb_sounds.default_soil(),
})
pmb_util.register_slab("pmb_soil:sand", {drop="pmb_soil:dirt_slab"})
pmb_util.register_stair("pmb_soil:sand", {drop="pmb_soil:dirt_stair"})

minetest.register_node('pmb_soil:gravel', {
  description = pmb_util.desc(S("Gravel"), "grey"),
  groups = { full_solid = 1, nature = 1, item_gravel = 1, solid = 1, suffocates = 2,
            oddly_breakable_by_hand = 2, crumbly = 1, falling_node = 1, },
  tiles = { 'pmb_gravel.png' },
  sounds = pmb_sounds.default_soil(),
})
pmb_util.register_slab("pmb_soil:gravel", {drop="pmb_soil:dirt_slab"})
pmb_util.register_stair("pmb_soil:gravel", {drop="pmb_soil:dirt_stair"})

minetest.register_node('pmb_soil:dirt', {
  description = pmb_util.desc(S("Dirt"), "grey"),
  _tt_long_desc = S("Dirty."),
  groups = { full_solid = 1, nature = 1, item_dirt = 1, solid = 1, suffocates = 2, oddly_breakable_by_hand = 2,
            crumbly = 1, soil = 1, dirt = 1, grass_can_grow = 1, },
  tiles = { 'pmb_dirt.png' },
  sounds = pmb_sounds.default_soil(),
  _on_node_update = function(pos, cause)
    if cause ~= "dig" and cause ~= "place" then return false end
    local nt = minetest.get_node_timer(pos)
    if nt:is_started() then return false end
    if minetest.get_item_group(minetest.get_node(vector.offset(pos, 0, 1, 0)).name, "full_solid") > 0 then return end
    local n = minetest.find_node_near(pos, 2, {"group:spreads_to_dirt"})
    if n == nil then return false end
    nt:start(math.random()*pmb_soil.grass_grow_time)
    pmb_soil.timer_add(1)
    return false
  end,
  on_timer = function(pos, elapsed)
    pmb_soil.spread_to(pos, "timer", "dirt", "group:spreads_to_dirt")
    pmb_soil.trigger_nearby_dirt(pos, "group:grass_can_grow")
  end
})
pmb_util.register_slab("pmb_soil:dirt", {drop="pmb_soil:dirt_slab"})
pmb_util.register_stair("pmb_soil:dirt", {drop="pmb_soil:dirt_stair"})

minetest.register_node('pmb_soil:clay', {
  description = pmb_util.desc(S("Clay"), "grey"),
  groups = { full_solid = 1, nature = 1, item_clay = 1, solid = 1, suffocates = 2, oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, clay = 1, },
  tiles = { 'pmb_clay.png' },
  sounds = pmb_sounds.default_soil(),
})


local function check_suffocate_grass(pos, cause)
  if cause ~= "place" then return false end
  return pmb_soil.check_for_grass_suffocate(pos)
end

local function trigger_dirt_to_check_for_grass(pos)
  pmb_soil.trigger_nearby_dirt(pos, "group:grass_can_grow")
end

---------------
-- NORMAL GRASS
---------------
minetest.register_node('pmb_soil:dirt_with_grass', {
  description = pmb_util.desc(S("Grassy Dirt"), "grey"),
  _tt_long_desc = S("Spreads to dirt"),
  groups = { full_solid = 1, nature = 1, item_dirt_with_grass = 1, solid = 1, suffocates = 2, topsoil = 1, grass_block = 1,
    oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, grass = 1, silk_touchable = 1, spreads_to_dirt = 1, },
  tiles = {
    'pmb_grass.png',
    'pmb_dirt.png',
    'pmb_grass_side.png',
  },
  drop = 'pmb_soil:dirt',
  sounds = pmb_sounds.default_soil(),
  _on_node_update = check_suffocate_grass,
  on_construct = trigger_dirt_to_check_for_grass,
})
pmb_util.register_slab("pmb_soil:dirt_with_grass", {drop="pmb_soil:dirt_slab", offset_textures=true})
pmb_util.register_stair("pmb_soil:dirt_with_grass", {drop="pmb_soil:dirt_stair", offset_textures=true})

---------------
-- GRASS VARIANTS
---------------
for i=1, 4 do
  minetest.register_node('pmb_soil:grass_variant_'..i, {
    description = pmb_util.desc(S("Grassy Dirt"), "grey"),
    _tt_long_desc = S("Spreads to dirt"),
    groups = { full_solid = 1, nature = 1, ["item_grass_"..i] = 1, solid = 1, suffocates = 2, topsoil = 1, grass_block = 1,
      oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, grass = 1, silk_touchable = 1, spreads_to_dirt = 1, },
    tiles = {
      'pmb_grass_variant_'..i..'.png',
      'pmb_dirt.png',
      'pmb_grass_side_variant_'..i..'.png',
    },
    drop = 'pmb_soil:dirt',
    sounds = pmb_sounds.default_soil(),
    _on_node_update = check_suffocate_grass,
    on_construct = trigger_dirt_to_check_for_grass,
  })
  pmb_util.register_slab("pmb_soil:grass_variant_"..i, {drop="pmb_soil:dirt_slab", offset_textures=true})
  pmb_util.register_stair("pmb_soil:grass_variant_"..i, {drop="pmb_soil:dirt_stair", offset_textures=true})
end
---------------
-- FOREST GRASS
---------------
minetest.register_node('pmb_soil:forest_grass', {
  description = pmb_util.desc(S("Forest Grass"), "grey"),
  groups = { full_solid = 1, nature = 1, item_forest_grass = 1, solid = 1, suffocates = 2, topsoil = 1, forest = 1,
    oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, dirt = 1, silk_touchable = 1, },
  tiles = {
    'pmb_forest_grass.png',
    'pmb_dirt.png',
    'pmb_forest_grass_side.png',
  },
  drop = 'pmb_soil:dirt',
  sounds = pmb_sounds.default_soil(),
  _on_node_update = check_suffocate_grass,
  on_construct = trigger_dirt_to_check_for_grass,
})
pmb_util.register_slab("pmb_soil:forest_grass", {drop="pmb_soil:dirt_slab", offset_textures=true})
pmb_util.register_stair("pmb_soil:forest_grass", {drop="pmb_soil:dirt_stair", offset_textures=true})

minetest.register_node('pmb_soil:forest_dirt', {
  description = pmb_util.desc(S("Forest Dirt"), "grey"),
  groups = { full_solid = 1, nature = 1, item_forest_dirt = 1, solid = 1, suffocates = 2, topsoil = 1, forest = 1,
    oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, dirt = 1, silk_touchable = 1, spreads_to_dirt = 1, },
  tiles = {
    'pmb_forest_dirt.png',
    'pmb_dirt.png',
    'pmb_forest_dirt_side.png',
  },
  drop = 'pmb_soil:dirt',
  sounds = pmb_sounds.default_soil(),
  _on_node_update = check_suffocate_grass,
  on_construct = trigger_dirt_to_check_for_grass,
})
pmb_util.register_slab("pmb_soil:forest_dirt", {drop="pmb_soil:dirt_slab", offset_textures=true})
pmb_util.register_stair("pmb_soil:forest_dirt", {drop="pmb_soil:dirt_stair", offset_textures=true})

for i = 1, 2 do
  minetest.register_node('pmb_soil:forest_grass_'..i, {
    description = pmb_util.desc(S("Forest Grass"), "grey"),
    groups = { full_solid = 1, nature = 1, item_forest_grass = 1, solid = 1, suffocates = 2, topsoil = 1, forest = 1,
      oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, dirt = 1, silk_touchable = 1, },
    tiles = {
      'pmb_forest_grass_'..i..'.png',
      'pmb_dirt.png',
      'pmb_forest_grass_side_'..i..'.png',
    },
    drop = 'pmb_soil:dirt',
    sounds = pmb_sounds.default_soil(),
    _on_node_update = check_suffocate_grass,
    on_construct = trigger_dirt_to_check_for_grass,
  })
  pmb_util.register_slab("pmb_soil:forest_grass_"..i, {drop="pmb_soil:dirt_slab", offset_textures=true})
  pmb_util.register_stair("pmb_soil:forest_grass_"..i, {drop="pmb_soil:dirt_stair", offset_textures=true})
end
---------------
-- SNOW GRASS
---------------
minetest.register_node('pmb_soil:grass_snow', {
  description = pmb_util.desc(S("Snowy Grass"), "grey"),
  groups = { full_solid = 1, nature = 1, item_grass_snow = 1, solid = 1, suffocates = 2, topsoil = 1, snow = 1,
    oddly_breakable_by_hand = 2, crumbly = 1, soil = 1, dirt = 1, spreads_to_dirt = 1 },
  tiles = {
    'pmb_snow.png',
    'pmb_dirt.png',
    'pmb_grass_snow_side.png',
  },
  drop = 'pmb_soil:dirt',
  sounds = pmb_sounds.default_snow(),
  _on_node_update = check_suffocate_grass,
  on_construct = trigger_dirt_to_check_for_grass,
})
pmb_util.register_slab("pmb_soil:grass_snow", {drop="pmb_soil:dirt_slab", offset_textures=true})
pmb_util.register_stair("pmb_soil:grass_snow", {drop="pmb_soil:dirt_stair", offset_textures=true})

---------------
-- SNOW BLOCK
---------------
minetest.register_node('pmb_soil:snow', {
  description = pmb_util.desc(S("Snow"), "grey"),
  groups = { full_solid = 1, nature = 1, item_snow = 1, solid = 1,
    oddly_breakable_by_hand = 1, crumbly = 1, snow = 1, suffocates = 2, cold = 1, silk_touchable = 1, },
  tiles = {
    'pmb_snow.png',
  },
  drop = 'pmb_soil:snow',
  sounds = pmb_sounds.default_snow(),
})


minetest.register_alias('pmb_nodes_surface:sand', 'pmb_soil:sand')
minetest.register_alias('pmb_nodes_surface:dirt', 'pmb_soil:dirt')
