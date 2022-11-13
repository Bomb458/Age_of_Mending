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

local size = 90
local np = {
    offset = -segment_height,
    scale = 7,
    spread = {x = size, y = size, z = size},
    seed = 436,
    octaves = 3,
}
local npt_size = 20
local npt = {
    offset = -80,
    scale = 130,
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
            scale     = 10,
            spread = {x = 14, y = 14, z = 14},
            seed       = np.seed + i * 15 + 2,
            octaves = 3,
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
    -- REMOVE MOST OF THE ISLANDS
    --------------------------------
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = "air",
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)),
            scale     = 1000,
            spread = {x = 140, y = 140, z = 140},
            seed       = np.seed + i * 15 + 2,
            octaves = 3,
        },
        np_stratum_thickness = {
            offset   = 3000,
            scale     = 6000,
            spread = {x = 700, y = 700, z = 700},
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
            offset   = segment_height * 2,
            scale     = 0,
            spread   = npt.spread,
            seed       = npt.seed + i * 97,
            octaves = npt.octaves,
            persistence = npt.persistence,
        },
        biomes = biome_list,
    })
    --------------------------------
    -- SPIKIFY THE BOTTOMS
    --------------------------------
    --------------------------------
    -- ADD SOIL
    --------------------------------
    local soil_spread = 10
    minetest.register_ore({
        ore_type       = "stratum",
        ore            = temp_node2,
        wherein        = {temp_node},
        y_min = alt_min,
        y_max = alt_max,
        clust_scarcity  = 1,
        noise_params    = {
            offset   = np.offset + pmb_islands.min + (i * (segment_height)) + segment_height - 2,
            scale     = np.scale,
            spread   = np.spread,
            seed       = np.seed + i * 15,
            octaves = np.octaves,
        },
        np_stratum_thickness = {
            offset   = segment_height * 2,
            scale     = 9,
            spread = {x = 9, y = 9, z = 9},
            seed       = npt.seed + i * 97 +1,
            octaves = 3,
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
            offset   = segment_height * 2,
            scale     = 0,
            spread   = npt.spread,
            seed       = npt.seed + i * 97,
            octaves = npt.octaves,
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









