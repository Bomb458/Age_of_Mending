local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

local pl = {}

local function get_shell()
    return {
        name = "",
        node = {name="air"},
    }
end



minetest.register_tool("pmb_admin_tools:fill", {
    description = pmb_util.desc(S("Fill Tool"), "purple"),
    _tt_long_desc = S("Fill tool"),
    _tt_how_to_use = S("Right click to select a node, left click drag to fill between points"),
    inventory_image = "pmb_admin_tools_fill.png",
    wield_image = "pmb_admin_tools_fill.png",
    tool_capabilities = {
		damage_groups = { fleshy = 999, cracky = 999 },
    },
    groups = { admin_tools = 1 },
    on_use = function (itemstack, player, pointed_thing)
        local pi = player_info and player_info.get(player)
        if pointed_thing.type ~= "node" then
            local feetpos = player:get_pos()
            feetpos.y = feetpos.y + 1
            pl[player].pos1 = feetpos
            return
        end
        if pi and pi.ctrl.aux1 then
            pl[player].pos1 = vector.copy(pointed_thing.under)
        else
            pl[player].pos1 = vector.copy(pointed_thing.above)
        end
    end,
    on_place = function(itemstack, player, pointed_thing)
        pl[player].node = table.copy(minetest.get_node(pointed_thing.under))
        minetest.log(minetest.get_node(pointed_thing.under).name)
    end,
    on_secondary_use = function(itemstack, player, pointed_thing)
        pl[player].node = {name="air"}
        minetest.log("air")
    end,
})

local function sort_positions(v, b)
    return vector.new(
        ((v.x <= b.x) and v.x) or b.x,
        ((v.y <= b.y) and v.y) or b.y,
        ((v.z <= b.z) and v.z) or b.z
    ),
    vector.new(
        ((v.x >= b.x) and v.x) or b.x,
        ((v.y >= b.y) and v.y) or b.y,
        ((v.z >= b.z) and v.z) or b.z
    )
end
local function all_nodes_in(v, b)
    local list = {}
    for z=v.z, b.z do
        for y=v.y, b.y do
            for x=v.x, b.x do
                list[#list+1] = vector.new(x,y,z)
            end
        end
    end
    return list
end

pmb_util.register_on_wield({
    name = "pmb_admin_tools:fill",
    on_step = function(player, dtime, itemstack)
        if not pl[player] then pl[player] = get_shell() end

        local pi = player_info and player_info.get(player)
        if pi and pi.just_released.dig then
            if not pl[player].pos1 then return end
            local eyepos = vector.add(player:get_pos(), player:get_eye_offset())
            eyepos.y = eyepos.y + 1.6
            local ray = minetest.raycast(eyepos, vector.add(eyepos, vector.multiply(player:get_look_dir(), 7)), false, false)
            for pointed_thing in ray do
                if pointed_thing.type == "node" then
                    if pi.ctrl.aux1 then
                        pl[player].pos2 = vector.copy(pointed_thing.under)
                    else
                        pl[player].pos2 = vector.copy(pointed_thing.above)
                    end
                    break
                end
            end
            if not pl[player].pos2 then pl[player].pos2 = eyepos end
            pl[player].pos1, pl[player].pos2 = sort_positions(pl[player].pos1, pl[player].pos2)
            local nodelist = all_nodes_in(pl[player].pos1, pl[player].pos2)
            minetest.bulk_set_node(nodelist, pl[player].node)
            pl[player].pos1, pl[player].pos2 = nil, nil
        end
    end,
    on_change_from_item = function(player)
        -- pl[player] = nil
        pl[player].pos2 = nil
        pl[player].pos1 = nil
    end,
})
