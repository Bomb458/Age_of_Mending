
pmb_inventory.registered_formspec_addons = {}
local fs_addons = pmb_inventory.registered_formspec_addons
function pmb_inventory.register_formspec_process(in_formspec, tag, func)
    if not fs_addons[in_formspec] then fs_addons[in_formspec] = {} end
    fs_addons[in_formspec][#fs_addons[in_formspec]+1] = {tag=tag, func=func}
end

function pmb_inventory.get_formspec_of_type(formspecid, flags)
    flags = flags or {}
    local out = {}
    for i, callbackdef in ipairs(fs_addons[formspecid] or {}) do
        out[#out+1] = callbackdef.func(flags)
    end
    return table.concat(out)
end


pmb_inventory.registered_formspec_actions = {}
-- if returns true, blocks other callbacks
local reg_actions = pmb_inventory.registered_formspec_actions
function pmb_inventory.register_on_formspec_action(formname, fieldname, callback)
    if not reg_actions[formname] then reg_actions[formname] = {} end
    if not reg_actions[formname][fieldname] then reg_actions[formname][fieldname] = {} end
    reg_actions[formname][fieldname] = callback
end

function pmb_inventory.on_player_receive_fields(player, formname, fields)
    if reg_actions[formname] then
        for key, val in pairs(fields) do
            if reg_actions[formname][key] then
                if reg_actions[formname][key](player, formname, fields) then return end
            end
        end
    end
    if reg_actions["_any"] then
        for key, val in pairs(fields) do
            if reg_actions["_any"][key] then
                if reg_actions["_any"][key](player, formname, fields) then return end
            end
        end
    end
end

-- gets the context for a node so its formspec is linked to its inventory
function pmb_inventory.get_node_formspec_context_pos(pos)
    pos = vector.round(pos)
    return "nodemeta:"..pos.x..","..pos.y..","..pos.z..""
end

minetest.register_on_player_receive_fields(function(player, formname, fields)
    return pmb_inventory.on_player_receive_fields(player, formname, fields)
end)

local function tmpfix(pos, formname, fields, player)
    if not minetest.is_player(player) then return end
    for _, func in ipairs(minetest.registered_on_player_receive_fields) do
        func(player, formname, fields)
    end
end

minetest.register_on_mods_loaded(function()
    for nodename, def in pairs(minetest.registered_nodes) do
        if def._has_formspec then
            minetest.override_item(nodename, {
                on_receive_fields = tmpfix
            })
        end
    end
end)
