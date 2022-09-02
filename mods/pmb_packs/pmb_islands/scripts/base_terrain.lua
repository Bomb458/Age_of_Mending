local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)


local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_islands.max
local alt_min = pmb_islands.min


local segment_count = 10
local segment_height = (pmb_islands.max - pmb_islands.min) / segment_count


local temp_node = "pmb_wood:ash_planks"
local temp_node2 = "pmb_wood:oak_planks"
local biome_list = {} -- pmb_biomes.islands

local size = 1000
local npt_size = 50
local np = {
    offset = -segment_height,
    scale = 50,
    spread = {x = size, y = size, z = size},
    seed = 436,
    octaves = 5,
}
local npt = {
    offset = -segment_height * 18,
    scale = segment_height * 20,
    spread = {x = npt_size, y = npt_size, z = npt_size*3},
    seed = 768,
    octaves = 4,
    persistence = 0.2
}


for i=0, segment_count do
    --------------------------------
    -- MAKE THE MAIN BULK
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = temp_node,
        wherein        = {"air"},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)),
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = npt.offset,
            scale     = npt.scale,
            spread   = npt.spread,
            seed       = npt.seed + i * 97,
            octaves = npt.octaves,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })
    --------------------------------
    -- FLATTEN THE TOPS
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "air",
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)) + segment_height,
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = segment_height * 3,
            scale     = 6,
            spread   = {x = 10, y = 10, z = 10},
            seed       = npt.seed + i * 97 + 20,
            octaves = 4,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })
    --------------------------------
    -- SPIKIFY THE BOTTOMS
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "air",
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)) - segment_height*2,
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = segment_height * 2,
            scale     = 30,
            spread   = {x = 10, y = 10, z = 10},
            seed       = npt.seed + i * 97 + 897,
            octaves = 4,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })
    --------------------------------
    -- ADD SOIL
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = temp_node2,
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)) + segment_height - 6,
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = segment_height * 3 - 10,
            scale     = 6 + 10,
            spread   = {x = 10, y = 10, z = 10},
            seed       = npt.seed + i * 97 + 20,
            octaves = 4,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })
    --------------------------------
    -- ADD GRASS
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "pmb_soil:dirt_with_grass",
        wherein        = {temp_node2},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)) + segment_height - 1,
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = segment_height * 3,
            scale     = 6,
            spread   = {x = 10, y = 10, z = 10},
            seed       = npt.seed + i * 97 + 20,
            octaves = 4,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })

    -- Clean up

    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "pmb_stone:stone",
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        biomes = biome_list,
    })
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "pmb_soil:dirt",
        wherein        = {temp_node2},
        y_min = alt_min,
        y_max = alt_max,
        biomes = biome_list,
    })
end









