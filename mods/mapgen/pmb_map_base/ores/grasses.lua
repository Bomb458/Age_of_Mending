


local function do_grass_stuff(num, seed)
  minetest.register_decoration({
    name = "pmb_flora:grass_"..num,
    deco_type = "simple",
    place_on = {"pmb_soil:dirt_with_grass"}, -- only on grasslike nodes
    sidelen = 16,
    noise_params = {
      offset = -0.0,
      scale = 0.05,
      spread = {x = 1, y = 2000, z = 2},
      seed = seed,
      octaves = 3,
      persist = 0.2
    },
    biomes = {},
    y_max = 1000,
    y_min = 1,
    decoration = "pmb_flora:grass_"..num,
  })
end


do_grass_stuff(0, 6546)
do_grass_stuff(1, 90)
do_grass_stuff(2, 345)