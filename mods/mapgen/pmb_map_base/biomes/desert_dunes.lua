
local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_vars.overworld.alt_max
local alt_min = pmb_vars.overworld.alt_min

-------------------------------
------------ BIOME ------------
-------------------------------

local this_biome = "desert_dunes"

pmb_biomes.register_biome({
    name = this_biome,

    node_top = "pmb_soil:sand",
    depth_top = 1,

    -- node_dust = "pmb_soil:clay",
    -- depth_dust = 1,

    node_filler = "pmb_soil:sand",
    depth_filler = 5,

    node_riverbed = "pmb_soil:sand",
    depth_riverbed = 3,

    y_max = sealevel + 10,
    y_min = sealevel - 13,
    vertical_blend = 2,

    heat_point = 80,
    humidity_point = 50,
}, {"desert", "overworld"})

local sch = pmb_sch.get_schematic_path

-------------------------------
--------- DECORATIONS ---------
-------------------------------

minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"pmb_soil:sand"},
    sidelen = 80,
    noise_params = {
        offset    = 0,
        scale     = 0.0001,
        spread    = {x=3, y=3, z=3},
        seed      = 7852,
        octaves   = 4,
        persist   = 1,
        lacunarity= 1,
        flags = "defaults",
    },
    biomes = {this_biome},
    y_min = -10,
    y_max = 200,
    schematic = sch("boulder_0"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -2
})
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"pmb_soil:sand"},
    sidelen = 80,
    noise_params = {
        offset    = 0,
        scale     = 0.0001,
        spread    = {x=3, y=3, z=3},
        seed      = 87,
        octaves   = 4,
        persist   = 1,
        lacunarity= 1,
        flags = "defaults",
    },
    biomes = {this_biome},
    y_min = -10,
    y_max = 200,
    schematic = sch("boulder_1"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -2
})
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"pmb_soil:sand"},
    sidelen = 80,
    noise_params = {
        offset    = 0,
        scale     = 0.0001,
        spread    = {x=3, y=3, z=3},
        seed      = 7852,
        octaves   = 4,
        persist   = 1,
        lacunarity= 1,
        flags = "defaults",
    },
    biomes = {this_biome},
    y_min = -10,
    y_max = 200,
    schematic = sch("boulder_2"),
    flags = "place_center_x, place_center_z, force_placement",
    rotation = "random",
    place_offset_y = -2
})
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"pmb_soil:sand"},
    sidelen = 80,
    noise_params = {
        offset      = 0,
        scale       = 0.0065,
        spread      = {x = 50, y = 50, z = 50},
        seed        = 77,
        octaves     = 3,
        persistence = 0.2,
        lacunarity  = 1.0,
    },
    biomes = {this_biome},
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("tree_oak_huge_0"),
    flags = "place_center_x, place_center_z",
    rotation = "random",
})

-- minetest.register_ore({
--     ore_type       = "stratum",
--     ore            = "pmb_soil:dirt",
--     wherein		   = {"pmb_soil:sand"},
--     y_min = alt_min,
--     y_max = alt_max,
--     clust_scarcity  = 1,
--     noise_params = {
--         offset      = 0,
--         scale       = 0,
--         spread      = {x = 50, y = 50, z = 50},
--         seed        = 77,
--         octaves     = 3,
--         persistence = 0.2,
--         lacunarity  = 1.0,
--     },
--     np_stratum_thickness = {
--         offset      = -70,
--         scale       = 100,
--         spread      = {x = 50, y = 50, z = 50},
--         seed        = 77,
--         octaves     = 3,
--         persistence = 0.2,
--         lacunarity  = 1.0,
--     },
--     biomes = {this_biome},
-- })