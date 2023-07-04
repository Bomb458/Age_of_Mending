local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_dimensions = {}
pmb_dimensions.registered_dimensions = {}

function pmb_dimensions.register_dimension(param)
    param.min_x = param.min_x or -30912
    param.min_y = param.min_y or -30912
    param.min_z = param.min_z or -30912
    param.max_x = param.max_x or 30927
    param.max_y = param.max_y or 30927
    param.max_z = param.max_z or 30927
    param.sealevel = param.sealevel or -30912
    param.ore_multiplier = param.ore_multiplier or 1

    pmb_dimensions.registered_dimensions[param.name] = param
end

function pmb_dimensions.is_in(dimension, pos)
    local d = pmb_dimensions.registered_dimensions[dimension]
    local v = pos
    if not d then return false end
    if d.is_full_strata then
        if v.y <= d.max_y and v.y >= d.min_y then
            return true
        end
    else
        if v.y <= d.max_y and v.y >= d.min_y
        and v.x <= d.max_x and v.x >= d.min_x
        and v.z <= d.max_z and v.z >= d.min_z then
            return true
        end
    end
    return false
end

-- register overworld
pmb_dimensions.register_dimension({
    name = "overworld",
    is_full_strata = true,
    min_y = -500,
    max_y = 2000,
    sea_level = 0,
    ore_multiplier = 1,
})
