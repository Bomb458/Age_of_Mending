


local sealevel = pmb_vars.overworld.sea_level
local alt_max = pmb_islands.max + 1000
local alt_min = pmb_islands.min

local biome_list = {} -- {"pmb_islands_low"}


local sch = pmb_trees.get_schematic_path

-- minetest.place_schematic(pos, schematic_path, "random", nil, false)

-- sparse trees
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.001,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_0"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})

-- sparse trees
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.004,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_2"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})
-- bushes in large sparse clumps
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.01,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_bush_0"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})
-- huge oak
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.002,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_huge_2"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})
-- huge oak
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.002,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_huge_1"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})
-- huge oak
minetest.register_decoration({
    deco_type = "schematic",
    place_on = {"group:soil"},
    sidelen = 80,
    fill_ratio = 0.0002,
    biomes = biome_list,
    y_max = alt_max,
    y_min = sealevel,
    schematic = sch("oak_huge_0"),
    flags = "all_floors, place_center_x, place_center_z",
    rotation = "random",
})
