local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_vars.overworld = {}

---------------------------------

pmb_vars.overworld.alt_min = -500
pmb_vars.overworld.alt_max = 1000
pmb_vars.overworld.sea_level = 0

pmb_vars.overworld.ore_multiplier = 1

function pmb_vars.overworld.is_in_overworld(pos)
    if pos.y > pmb_vars.overworld.alt_min
    and pos.y < pmb_vars.overworld.alt_max then
        return true
    else
        return false
    end
end
