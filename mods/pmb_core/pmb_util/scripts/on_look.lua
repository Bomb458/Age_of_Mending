--[[
 entity_def
_on_look_player = function(self, player, itemstack, dtime) end,
 node_def
_on_look_player = function(pos, node, player, itemstack, pointed_thing, dtime) end,
]]

local function get_eyepos(player)
    local eyepos = vector.add(player:get_pos(), vector.multiply(player:get_eye_offset(), 0.1))
    eyepos.y = eyepos.y + player:get_properties().eye_height
    return eyepos
end

local function get_tool_range(itemstack)
    local range = itemstack and itemstack:get_definition().range
    if not range then
        range = minetest.registered_items[""].range or 4
    end
    return range
end

local function on_look_player(itemstack, player, dtime)
    if not minetest.is_player(player) then return nil end
    local pos = get_eyepos(player)
    local range = get_tool_range(itemstack)
    local ray = minetest.raycast(pos, vector.add(pos, vector.multiply(player:get_look_dir(), range)), true, false)
    for pt in ray do
        if pt.ref and player ~= pt.ref then
            local ent = pt.ref:get_luaentity()
            if ent and ent._on_look_player then
                return ent._on_look_player(ent, player, itemstack, dtime)
            end
            return -- any entity stops further tests
        elseif pt.type == "node" then
            local def = minetest.registered_nodes[minetest.get_node(pt.under).name]
            if def._on_look_player then
                local node = minetest.get_node(pt.under)
                return def._on_look_player(pt.under, node, player, itemstack, pt, dtime) or itemstack
            end
            return -- any pointable node stops further tests
        end
    end
    return nil
end

minetest.register_globalstep(function(dtime)
    for i, player in ipairs(minetest.get_connected_players()) do
        local wield_stack = player:get_wielded_item()
        local ret = on_look_player(wield_stack, player, dtime)
        if ret and not wield_stack:equals(ret) then
            player:set_wielded_item(ret)
        end
    end
end)
