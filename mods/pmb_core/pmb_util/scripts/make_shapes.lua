



local slab_box = {
    -8/16,  -8/16, -8/16,
     8/16,   0,     8/16
}
local slab_count = 6
function pmb_util.register_slab(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    if not def then error(node_name.." is not a real node! Cannot make a slab!") end
    local name = string.split(node_name, ":")[1]
    def.groups.slab = 1
    def.groups["item_"..name.."_slab"] = 1
    def.groups.full_solid = 0
    def.description = (def.description .. ' slab')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.5) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if #def.tiles == 3 then
        def.tiles[3] = "[combine:16x16:0,8="..def.tiles[3]
    end
    def.node_box = {
        type = "fixed",
        fixed = slab_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        return minetest.rotate_and_place(itemstack, placer, pointed_thing)
    end

    minetest.register_node(node_name .. '_slab', def)

    minetest.register_craft({
        output = node_name..'_slab'.." "..slab_count,
        recipe = {
            {node_name, node_name, node_name}
        },
    })
end


--"[combine:16x16:0,8="..def.tiles[3]
-- takes (tiles) and gives back tiles that fit properly
local function get_stair_textures(t)
    return t
end


local stair_box = {
    {-8/16,-8/16, -8/16,
      8/16,    0,  8/16},
    {-8/16,    0,     0,
      8/16, 8/16,  8/16},
}
local stair_count = 6
function pmb_util.register_stair(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    if not def then error(node_name.." is not a real node! Cannot make a stair!") end
    local name = string.split(node_name, ":")[1]
    def.groups.stair = 1
    def.groups["item_"..name.."_stair"] = 1
    def.groups.full_solid = 0
    def.description = (def.description .. ' stair')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.75) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    if #def.tiles == 3 then
        def.tiles[3] = get_stair_textures(def.tiles)
    end
    def.node_box = {
        type = "fixed",
        fixed = stair_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        return minetest.rotate_and_place(itemstack, placer, pointed_thing)
    end

    minetest.register_node(node_name .. '_stair', def)

    minetest.register_craft({
        output = node_name..'_stair'.." "..stair_count,
        recipe = {
            {"",               "", node_name},
            {"",        node_name, node_name},
            {node_name, node_name, node_name},
        },
    })
end




-- local quarter_box = {
--     {-8/16, -8/16,     0,
--       8/16,    0,  8/16},
-- }
local quarter_box = {
    {    0, -8/16,     0,
      8/16,  8/16,  8/16},
}
local quarter_count = 2
function pmb_util.register_quarter(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    if not def then error(node_name.." is not a real node! Cannot make a quarter!") end
    local name = string.split(node_name, ":")[1]
    def.groups.quarter = 1
    def.groups["item_"..name.."_quarter"] = 1
    def.groups.full_solid = 0
    def.description = (def.description .. ' quarter')
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.25) end
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    def.node_box = {
        type = "fixed",
        fixed = quarter_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        return minetest.rotate_and_place(itemstack, placer, pointed_thing)
    end

    minetest.register_node(node_name .. '_quarter', def)

    minetest.register_craft({
        output = node_name..'_quarter'.." "..quarter_count,
        recipe = {
            {node_name},
            {node_name},
        },
    })
end

local w = 4.1
local post_box = {
    {-w/16, -8/16, -w/16,
      w/16,  8/16,  w/16},
}
local post_count = 3
function pmb_util.register_post(node_name, flags)
    if not flags then flags = {} end
    local def = table.copy(minetest.registered_nodes[node_name])
    if not def then error(node_name.." is not a real node! Cannot make a post!") end
    local name = string.split(node_name, ":")[1]
    def.groups.post = 1
    def.groups["item_"..name.."_post"] = 1
    def.groups.full_solid = 0
    if def.groups.fuel then def.groups.fuel = math.floor(def.groups.fuel * 0.25) end
    def.description = (def.description .. ' post')
    def.drawtype = "nodebox"
    def.paramtype = "light"
    def.paramtype2 = "facedir"
    if flags.drop then def.drop = flags.drop end
    def.node_box = {
        type = "fixed",
        fixed = post_box
    }
    def.on_place = function(itemstack, placer, pointed_thing)
        return minetest.rotate_and_place(itemstack, placer, pointed_thing)
    end

    minetest.register_node(node_name .. '_post', def)

    minetest.register_craft({
        output = node_name..'_post'.." "..post_count,
        recipe = {
            {node_name, "", ""},
            {"",node_name,""},
            {"", "", node_name},
        },
    })
end



function pmb_util.register_all_shapes(node_name, exclude)
    pmb_util.register_slab(node_name)
    pmb_util.register_stair(node_name)
    -- pmb_util.register_quarter(node_name)
    pmb_util.register_post(node_name)
end
