
minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_soil:gravel",
  wherein		= {"group:stone", "pmb_soil:dirt"},
  clust_scarcity	= 550,
  clust_num_ores	= 10,
  clust_size	= 5,
  y_min		= -100,
  y_max		= 3000,
  biomes = pmb_biomes.registered,
})

minetest.register_ore({
  ore_type	= "blob",
  ore		    = "pmb_stone:granite",
  wherein		= {"group:stone"},
  clust_scarcity	= 50050,
  clust_num_ores	= 40,
  clust_size	= 20,
  y_min		= -100,
  y_max		= 3000,
  biomes = pmb_biomes.registered,
})
