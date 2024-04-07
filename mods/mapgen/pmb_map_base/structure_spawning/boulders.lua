local sch = pmb_sch.get_schematic_path



function pmb_biomes.add_boulders(biome, boulder_chance_mult, height, np)
    boulder_chance_mult = boulder_chance_mult or 0.4-- BOULDERS
    minetest.register_decoration({
        deco_type = "schematic",
        place_on = {"group:soil"},
        sidelen = 8,
        fill_ratio = 0.0007 * (boulder_chance_mult or 1),
        noise_params = np or nil,
        biomes = {biome},
        y_min = -10,
        y_max = 200,
        schematic = sch("boulder_0"),
        flags = "place_center_x, place_center_z, force_placement",
        rotation = "random",
        place_offset_y = -2 + height
    })
    minetest.register_decoration({
        deco_type = "schematic",
        place_on = {"group:soil"},
        sidelen = 8,
        fill_ratio = 0.0007 * (boulder_chance_mult or 1),
        noise_params = np or nil,
        biomes = {biome},
        y_min = -10,
        y_max = 200,
        schematic = sch("boulder_1"),
        flags = "place_center_x, place_center_z, force_placement",
        rotation = "random",
        place_offset_y = -2 + height
    })
    minetest.register_decoration({
        deco_type = "schematic",
        place_on = {"group:soil"},
        sidelen = 8,
        fill_ratio = 0.0007 * (boulder_chance_mult or 1),
        noise_params = np or nil,
        biomes = {biome},
        y_min = -10,
        y_max = 200,
        schematic = sch("boulder_2"),
        flags = "place_center_x, place_center_z, force_placement",
        rotation = "random",
        place_offset_y = -5 + height
    })
    minetest.register_decoration({
        deco_type = "schematic",
        place_on = {"group:soil"},
        sidelen = 8,
        fill_ratio = 0.0007 * (boulder_chance_mult or 1),
        noise_params = np or nil,
        biomes = {biome},
        y_min = -10,
        y_max = 200,
        schematic = sch("boulder_3"),
        flags = "place_center_x, place_center_z, force_placement",
        rotation = "random",
        place_offset_y = -7 + height
    })
end
