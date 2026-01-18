
local sealevel = aom_vars.overworld.sea_level
local alt_max = aom_vars.overworld.alt_max
local alt_min = aom_vars.overworld.alt_min

local size = 10

local biomes = {"grasslands", "oak_forest", "taiga_tall_dense"}
local function do_flax_stuff(num, seed)
    minetest.register_decoration({
        -- name = "aom_flora:flax_"..num,
        deco_type = "simple",
        place_on = {"group:soil"}, -- only on grasslike nodes
        sidelen = 2,
        noise_params = {
            offset = -0.9 + (3-num)*0.05,
            scale = 1.1,
            spread = {x = size, y = size, z = size},
            seed = seed,
            octaves = 4,
            persist = 0.1,
            lucanarity = 1.7,
        },
        biomes = biomes,
        y_max = alt_max,
        y_min = sealevel + 1,
        decoration = "aom_flora:flax_"..num,
        _layer = 46,
    })
end

do_flax_stuff(3, 43)
do_flax_stuff(2, 43)
do_flax_stuff(1, 43)
do_flax_stuff(0, 43)



--mix with grass

local function do_grass_stuff(num, seed)
    minetest.register_decoration({
        -- name = "aom_flora:grass_"..num.."_for_flax",
        deco_type = "simple",
        place_on = {"group:soil"}, -- only on grasslike nodes
        sidelen = 2,
        noise_params = {
            offset = -1.35 - num*0.1,
            scale = 1.8,
            spread = {x = size, y = size, z = size},
            seed = seed,
            octaves = 2,
            persist = 0.2
        },
        biomes = biomes,
        y_max = alt_max,
        y_min = sealevel + 1,
        decoration = "aom_flora:grass_"..num,
        _layer = 46,
    })
end

do_grass_stuff(2, 43)
do_grass_stuff(1, 43)
do_grass_stuff(0, 43)
