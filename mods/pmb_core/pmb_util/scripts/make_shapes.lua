


local function texture_align_world(tiles)
    local r = {}
    for i, t in pairs(tiles) do
        if t.name then
            r[i] = {name = t.name}
        else
            r[i] = {name = t}
        end
        r[i].align_style = "world"
        r[i].scale = t.scale or 1
    end
    return r
end

pmb_util.shapes = {}
function pmb_util.shapes.rotate_fix(tiles)
    local ret = {}
    local fallback
    if type(tiles[1]) == "table" then fallback = tiles[1].name
    else fallback = tiles[1] end

    -- fill the slots
    for i = 1, 6 do
        if tiles[i] and (type(tiles[i]) == "table") then
            ret[i] = table.copy(tiles[i])
        elseif tiles[i] then
            ret[i] = {
                name = tiles[i]
            }
        else
            ret[i] = {
                name = fallback
            }
        end
    end

    -- actually fix stuff now
    local k = 1
    ret[k].name = ret[k].name .. "^[transformFX"
    -- ret[k].name = "white.png"
    return ret
end

local slab_box = {
    -8/16,  -8/16, -8/16,
     8/16,   0,     8/16
}
function pmb_util.register_slab(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    def.groups = table.copy(def.groups)
    if not def then error(node_name.." is not a real node! Cannot make a slab!") end
    local name = string.split(node_name, ":")[1]
    def.groups.slab = 1
    def.groups.shape = 1
    def.groups["item_"..name.."_slab"] = 1
    def.groups.full_solid = 0
    for i, group in pairs(flags and flags.remove_groups or {}) do
        if def.groups[group] then
            def.groups[group] = nil
        end
    end
    def.description = (def.description .. ' slab')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.5) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if flags.tiles then
        def.tiles = flags.tiles
    elseif flags.offset_textures == true then
        def.tiles[3] = "[combine:16x16:0,8="..def.tiles[3]
    elseif not flags.no_world_align then
        def.tiles = texture_align_world(def.tiles)
    end
    def.use_texture_alpha = "clip"
    def.node_box = {
        type = "fixed",
        fixed = slab_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        local pi = player_info.get(placer)
        if pi and not (pi.ctrl.sneak and pi.ctrl.aux1) then
            return pmb_util.rotate_and_place_stair(itemstack, placer, pointed_thing, {no_yaw=true})
        else
            return minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_facedir=true})
        end
    end
    def._full_block = node_name

    minetest.register_node(node_name .. '_slab', def)

    if minetest.get_modpath("pmb_tcraft") then
        pmb_tcraft.register_craft({
            output = node_name..'_slab'.." ".."8",
            items = {
                [node_name] = 4,
            }
        })
    end
end


-- Takes (tiles) and gives back tiles that fit properly for a stair texture, 
-- assuming you want the top of the side [3] texture to line up with the top of the steps
local function get_stair_textures(t)
    local r = {}
    r[1] = t[1]
    r[2] = t[2]
    -- right side
    r[3] = "[combine:16x16:0,8="..t[3]..":8,0="..t[3]
    -- left side
    r[4] = "[combine:16x16:0,8="..t[3]..":-8,0="..t[3]
    -- front side (facing away)
    r[5] = t[3]
    -- back side (facing player)
    r[6] = "[combine:16x16:0,0="..t[3]..":0,8="..t[3]
    return r
end

local stair_box = {
    {-8/16,-8/16, -8/16,
      8/16,    0,  8/16},
    {-8/16,    0,     0,
      8/16, 8/16,  8/16},
}
function pmb_util.register_stair(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    def.groups = table.copy(def.groups)
    if not def then error(node_name.." is not a real node! Cannot make a stair!") end
    local name = string.split(node_name, ":")[1]
    def.groups.stair = 1
    def.groups.shape = 1
    def.groups["item_"..name.."_stair"] = 1
    def.groups.full_solid = 0
    for i, group in pairs(flags and flags.remove_groups or {}) do
        if def.groups[group] then
            def.groups[group] = nil
        end
    end
    def.description = (def.description .. ' stair')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.75) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if flags.tiles then
        def.tiles = flags.tiles
    elseif flags.offset_textures == true then
        def.tiles = (get_stair_textures(def.tiles))
    elseif not flags.no_world_align then
        def.tiles = texture_align_world(def.tiles)
    end
    def.use_texture_alpha = "clip"
    def.node_box = {
        type = "fixed",
        fixed = stair_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        local pi = player_info.get(placer)
        if pi and not (pi.ctrl.sneak and pi.ctrl.aux1) then
            return pmb_util.rotate_and_place_stair(itemstack, placer, pointed_thing, {no_yaw=false})
        else
            return minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_facedir=nil,})
        end
    end
    def._full_block = node_name

    minetest.register_node(node_name .. '_stair', def)

    if minetest.get_modpath("pmb_tcraft") then
        pmb_tcraft.register_craft({
            output = node_name..'_stair'.." ".."6",
            items = {
                [node_name] = 4,
            }
        })
    end
end




-- local beam_box = {
--      -8/16, -8/16,     0,
--       8/16,    0,  8/16,
-- }
local beam_box = {
    -2/16,  -8/16,  -8/16,
     2/16,   0/16,   8/16,
}
function pmb_util.register_beam(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    def.groups = table.copy(def.groups)
    if not def then error(node_name.." is not a real node! Cannot make a beam!") end
    local name = string.split(node_name, ":")[1]
    def.groups.beam = 1
    def.groups.shape = 1
    def.groups["item_"..name.."_beam"] = 1
    def.groups.full_solid = 0
    for i, group in pairs(flags and flags.remove_groups or {}) do
        if def.groups[group] then
            def.groups[group] = nil
        end
    end
    def.description = (def.description .. ' beam')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.25) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if flags.tiles then
        def.tiles = flags.tiles
    elseif flags.offset_textures == true then
        def.tiles[3] = {name="[combine:16x16:0,8="..def.tiles[3]}
    elseif not flags.no_world_align then
        def.tiles = texture_align_world(def.tiles)
    end
    if not flags.no_texture_fix then
        def.tiles = pmb_util.shapes.rotate_fix(def.tiles)
    end
    def.use_texture_alpha = "clip"
    def.node_box = {
        type = "fixed",
        fixed = beam_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        local pi = player_info.get(placer)
        if pi and not (pi.ctrl.sneak and pi.ctrl.aux1) then
            return pmb_util.rotate_and_place_stair(itemstack, placer, pointed_thing, {no_yaw=false})
        else
            return minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_facedir=nil,})
        end
    end
    def._full_block = node_name

    minetest.register_node(node_name .. '_beam', def)

    if minetest.get_modpath("pmb_tcraft") then
        pmb_tcraft.register_craft({
            output = node_name..'_beam'.." ".."8",
            items = {
                [node_name] = 2,
            }
        })
    end
end

local w = 4
local post_box = {
    {-w/16, -8/16, -w/16,
      w/16,  8/16,  w/16},
}
local post_count = 3
function pmb_util.register_post(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    def.groups = table.copy(def.groups)
    if not def then error(node_name.." is not a real node! Cannot make a post!") end
    local name = string.split(node_name, ":")[1]
    def.groups.post = 1
    def.groups.shape = 1
    def.groups["item_"..name.."_post"] = 1
    def.groups.full_solid = 0
    for i, group in pairs(flags and flags.remove_groups or {}) do
        if def.groups[group] then
            def.groups[group] = nil
        end
    end
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.25) end
    def.description = (def.description .. ' post')
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if flags.tiles then
        def.tiles = flags.tiles
    elseif not flags.no_world_align then
        def.tiles = texture_align_world(def.tiles)
    end
    if not flags.no_texture_fix then
        def.tiles = pmb_util.shapes.rotate_fix(def.tiles)
    end
    def.node_box = {
        type = "fixed",
        fixed = post_box
    }
    def.use_texture_alpha = "clip"
    def.on_place = function(itemstack, placer, pointed_thing)
        return minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_facedir=true})
    end
    def._full_block = node_name

    minetest.register_node(node_name .. '_post', def)

    if minetest.get_modpath("pmb_tcraft") then
        pmb_tcraft.register_craft({
            output = node_name..'_post'.." ".."8",
            items = {
                [node_name] = 2,
            }
        })
    end
end


w = 8
local quarter_box = {
    {-8/16, -8/16, -8/16,
      0/16,  0/16,  8/16},
}
function pmb_util.register_quarter(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    def.groups = table.copy(def.groups)
    if not def then error(node_name.." is not a real node! Cannot make a quarter!") end
    local name = string.split(node_name, ":")[1]
    def.groups.post = 1
    def.groups.shape = 1
    def.groups["item_"..name.."_quarter"] = 1
    def.groups.full_solid = 0
    for i, group in pairs(flags and flags.remove_groups or {}) do
        if def.groups[group] then
            def.groups[group] = nil
        end
    end
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.25) end
    def.description = (def.description .. " quarter")
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if flags.tiles then
        def.tiles = flags.tiles
    elseif not flags.no_world_align then
        def.tiles = texture_align_world(def.tiles)
    end
    if not flags.no_texture_fix then
        def.tiles = pmb_util.shapes.rotate_fix(def.tiles)
    end
    def.node_box = {
        type = "fixed",
        fixed = quarter_box
    }
    def.use_texture_alpha = "clip"
    def.on_place = function(itemstack, placer, pointed_thing)
        local pi = player_info.get(placer)
        if pi and not (pi.ctrl.sneak and pi.ctrl.aux1) then
            return pmb_util.rotate_and_place_quarter(itemstack, placer, pointed_thing, {no_yaw=false})
        else
            return minetest.rotate_and_place(itemstack, placer, pointed_thing, nil, {force_facedir=nil,})
        end
    end
    def._full_block = node_name

    minetest.register_node(node_name .. "_quarter", def)

    if minetest.get_modpath("pmb_tcraft") then
        pmb_tcraft.register_craft({
            output = node_name.."_quarter".." 8",
            items = {
                [node_name] = 2,
            }
        })
    end
end


local shapes = {
    slab = pmb_util.register_slab,
    stair = pmb_util.register_stair,
    post = pmb_util.register_post,
    beam = pmb_util.register_beam,
    quarter = pmb_util.register_quarter,
}
function pmb_util.register_all_shapes(node_name, exclude, flags)
    exclude = exclude or {}
    for shape, func in pairs(shapes) do
        if not exclude[shape] then
            func(node_name, flags)
        end
    end
end
