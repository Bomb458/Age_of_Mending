

local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)


pmb_underworld = {}

pmb_vars.underworld = {}

pmb_vars.underworld.alt_min = -1000
pmb_vars.underworld.alt_max = -499
pmb_vars.underworld.sea_level = 0


-- nodes
dofile(mod_path .. DIR_DELIM .. "nodes" .. DIR_DELIM .. "glow_rock.lua")
dofile(mod_path .. DIR_DELIM .. "nodes" .. DIR_DELIM .. "rock.lua")



-- mapgen
dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "clearer.lua")
dofile(mod_path .. DIR_DELIM .. "scripts" .. DIR_DELIM .. "base_terrain.lua")




local set_light = function(minp, maxp, seed)
	local vm = minetest.get_voxel_manip(minp, maxp)
	vm:update_liquids()
	vm:write_to_map()
	vm:update_map()
end
minetest.register_on_generated(set_light)
