local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

local vmax = pmb_underworld.alt_max
local vmin = pmb_underworld.alt_min


local size = 200
local c = math.floor(math.abs(vmax - vmin)/200)
local thickness = -590
local craziness = 500
-- local i = 1
for i=1, c do
  -- add some back in
  -- minetest.register_ore({
  --   ore_type       = "stratum",
  --   ore            = "pmb_underworld:workaround_node",
  --   wherein        = {"pmb_underworld:worknode_topsoil"},
  --   y_min = vmin,
  --   y_max = vmax,
  --   biomes = {"underworld_blue"},
  -- })
  local sizeash = 700
  minetest.register_ore({
    ore_type       = "stratum",
    ore            = "pmb_underworld:ash",
    wherein        = {"pmb_underworld:worknode_topsoil"},
    y_min = vmin,
    y_max = vmax,
    clust_scarcity  = 1,
    noise_params    = {
      offset = vmin + vmax / 2,
      scale = 900,
      spread = {x = sizeash, y = sizeash, z = sizeash},
      seed = 36343,
      octaves = 6,
    },
    np_stratum_thickness = {
      offset = -200,
      scale = 700,
      spread = {x = 100, y = 100, z = 100},
      seed = 32,
      octaves = 3,
      persistence = 0.7
    },
    stratum_thickness = 20,
    biomes = {"underworld", "underworld_bridges"},
  })
  ------------------------------------------------
  ------- FLORA
  ------------------------------------------------
  if true then
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_coral",
      wherein        = {"pmb_underworld:worknode_topsoil"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = size, y = size, z = size},
        seed = 78686,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -100,
        scale = 500,
        spread = {x = 100, y = 100, z = 100},
        seed = 325,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld_coral"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_coral_top",
      wherein        = {"pmb_underworld:worknode_topsoil"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = size, y = size, z = size},
        seed = 78686,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -50,
        scale = 500,
        spread = {x = 100, y = 100, z = 100},
        seed = 325,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld_coral"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_coral_sparse",
      wherein        = {"pmb_underworld:worknode_topsoil"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = size, y = size, z = size},
        seed = 78686,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -20,
        scale = 500,
        spread = {x = 100, y = 100, z = 100},
        seed = 325,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld_coral"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_coral_top",
      wherein        = {"pmb_underworld:lava_coral"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = 50, y = 50, z = 50},
        seed = 3753,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -700,
        scale = 1400,
        spread = {x = 10, y = 10, z = 10},
        seed = 435,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld_coral"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_coral_sparse",
      wherein        = {"pmb_underworld:lava_coral"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = 50, y = 50, z = 50},
        seed = 534,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -700,
        scale = 1400,
        spread = {x = 20, y = 20, z = 20},
        seed = 53,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld_coral"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:lava_rock",
      wherein        = {"pmb_underworld:lava_coral"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = 50, y = 50, z = 50},
        seed = 2432,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = -700,
        scale = 1400,
        spread = {x = 20, y = 20, z = 20},
        seed = 26345,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld", "underworld_coral", "underworld_bridges"},
    })
    minetest.register_ore({
      ore_type       = "stratum",
      ore            = "pmb_underworld:glow_rock",
      wherein        = {"pmb_underworld:worknode_topsoil"},
      y_min = vmin,
      y_max = vmax,
      clust_scarcity  = 1,
      noise_params    = {
        offset = vmin + vmax / 2,
        scale = 900,
        spread = {x = 100, y = 100, z = 100},
        seed = 890,
        octaves = 5,
      },
      np_stratum_thickness = {
        offset = 5,
        scale = 200,
        spread = {x = 90, y = 90, z = 90},
        seed = 324,
        octaves = 3,
        persistence = 0.7
      },
      stratum_thickness = 20,
      biomes = {"underworld", "underworld_coral", "underworld_bridges"},
    })
  end
end

minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock",
  wherein        = {"pmb_underworld:workaround_node"},
  y_min = vmin,
  y_max = vmax,
})

minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:lava_rock_coral",
  wherein        = {"pmb_underworld:worknode_topsoil"},
  y_min = pmb_underworld.alt_min,
  y_max = pmb_underworld.alt_max,
  biomes = {"underworld_coral"}
})

-- minetest.register_ore({
--   ore_type       = "stratum",
--   ore            = "pmb_underworld:fog",
--   wherein        = {"pmb_underworld:worknode_dust"},
--   y_min = pmb_underworld.alt_min,
--   y_max = pmb_underworld.alt_max,
--   biomes = {"underworld_coral"}
-- })


minetest.register_ore({
  ore_type       = "stratum",
  ore            = "pmb_underworld:fog",
  wherein        = {"pmb_underworld:worknode_dust", "pmb_underworld:worknode_ceiling"},
  y_min = vmin,
  y_max = vmax,
  clust_scarcity  = 1,
  noise_params    = {
    offset = vmin + vmax / 2,
    scale = math.abs(vmax - vmin),
    spread = {x = 50, y = 50, z = 50},
    seed = 765,
    octaves = 5,
  },
  np_stratum_thickness = {
    offset = 100,
    scale = 80,
    spread = {x = 40, y = 40, z = 40},
    seed = 654,
    octaves = 3,
    persistence = 0.7
  },
  stratum_thickness = 20,
  biomes = {"underworld_coral"},
})




-- biome soil lists
dofile(mod_path .. DIR_DELIM .. "mapgen" .. DIR_DELIM .. "biome_soils" .. DIR_DELIM .. "arlior_meadow.lua")
dofile(mod_path .. DIR_DELIM .. "mapgen" .. DIR_DELIM .. "biome_soils" .. DIR_DELIM .. "arlior_growth.lua")
