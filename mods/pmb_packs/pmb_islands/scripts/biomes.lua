local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_islands.max
local alt_min = pmb_islands.min

pmb_biomes.register_biome({
    name = 'pmb_islands_low',

    node_top = 'pmb_soil:dirt',
    depth_top = 1,

    node_filler = 'pmb_soil:dirt',
    depth_filler = 5,

    node_riverbed = 'pmb_soil:sand',
    depth_riverbed = 3,

    y_max = pmb_islands.max,
    y_min = pmb_vars.overworld.sea_level,
    vertical_blend = 10,

    heat_point = 50,
    humidity_point = 45,
    }, {"islands", "overworld"}
)
