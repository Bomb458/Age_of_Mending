
ItemExtensions.on_move = {}

ItemExtensions.on_move.listeners = {}

function ItemExtensions.on_move.register_on_move_item(name, func)
    if not ItemExtensions.on_move.listeners[name] then ItemExtensions.on_move.listeners[name] = {} end
    ItemExtensions.on_move.listeners[name][#ItemExtensions.on_move.listeners[name]+1] = func
end

local function fix_bad_inventory_info_fields(player, action, inventory, inventory_info)
    local info = {}
    -- deal with the silly way this callback gives its parameters
    if (action == "move") then
        info.to_list = inventory_info.to_list
        info.to_index = inventory_info.to_index
        info.from_list = inventory_info.from_list
        info.from_index = inventory_info.from_index
        info.from_stack = inventory:get_stack(inventory_info.from_list, inventory_info.from_index)
        info.to_stack = inventory:get_stack(inventory_info.to_list, inventory_info.to_index)
        info.stack = info.to_stack
    elseif (action == "put") then
        info.to_list = inventory_info.listname
        info.to_index = inventory_info.index
        info.stack = inventory_info.stack
    elseif (action == "take") then
        info.from_list = inventory_info.listname
        info.from_index = inventory_info.index
        info.from_stack = inventory_info.stack
        info.stack = inventory_info.stack
    end
    return info
end

core.register_on_player_inventory_action(function(player, action, inventory, inventory_info)
    local info = fix_bad_inventory_info_fields(player, action, inventory, inventory_info)
    ItemExtensions.on_move._on_moved(player, info)
end)


function ItemExtensions.on_move._on_moved(player, info)
    if not info.from_stack then
        core.log("NO STACK")
        return
    end
    local stack = info.from_stack
    local name = stack:get_name()
    local idef = stack:get_definition()
    if not idef then return end

    if idef._on_inventory_moved then
        idef._on_inventory_moved(stack, player, info)
    end

    for i, func in pairs(ItemExtensions.on_move.listeners[name] or {}) do
        func(stack, player, info)
    end

    if not stack then return end
    ItemExtensions.equipment._test_and_call_equipment(stack, player, info, idef)
end

-- when joining, pretend all the items got put in the inventory, in case they need to run init
core.register_on_joinplayer(function(player, last_login)
    core.after(0.1, function()
        if not player then return end
        local inv = player:get_inventory()
        if not inv then return end
        for listname, list in pairs(inv:get_lists()) do
            for i = 1, inv:get_size(listname) do
                local stack = inv:get_stack(listname, i)
                local name = stack:get_name()
                if name then
                    ItemExtensions.on_move._on_moved(player, {
                        to_list = listname,
                        to_index = i,
                        from_stack = stack,
                        stack = stack,
                        is_from_joining = true,
                    })
                end
            end
        end
    end)
end)

-----------------------------------------------------------------
-- binding groups to inventory slots and lists, allowing movement
-----------------------------------------------------------------

ItemExtensions.on_move._inventory_slot_groups = {}
ItemExtensions.on_move._inventory_list_groups = {}

function ItemExtensions.on_move.bind_group_to_inventory_slot(group, listname, listindex)
    local invslots = ItemExtensions.on_move._inventory_slot_groups
    if not invslots[listname] then invslots[listname] = {} end
    if not invslots[listname][listindex] then invslots[listname][listindex] = {} end
    table.insert(invslots[listname][listindex], group)
end

function ItemExtensions.on_move.bind_group_to_inventory_list(group, listname)
    local invslots = ItemExtensions.on_move._inventory_list_groups
    if not invslots[listname] then invslots[listname] = {} end
    table.insert(invslots[listname], group)
end

-- ItemExtensions.on_move.bind_group_to_inventory_list("armor_any_slot", "armor")
-- ItemExtensions.on_move.bind_group_to_inventory_slot("armor_head", "armor", 1)
-- ItemExtensions.on_move.bind_group_to_inventory_slot("armor_chest", "armor", 2)
-- ItemExtensions.on_move.bind_group_to_inventory_slot("armor_legs", "armor", 3)
-- ItemExtensions.on_move.bind_group_to_inventory_slot("armor_boots", "armor", 4)

core.register_allow_player_inventory_action(function(player, action, inventory, inventory_info)
    local info = fix_bad_inventory_info_fields(player, action, inventory, inventory_info)

    core.log(tostring(info.from_stack) .. "  :  " .. tostring(info.to_stack))

    local idef = info.from_stack and info.from_stack:get_definition()
    if not idef then return end

    if idef._on_inventory_move_allow then
        local ret = idef._on_inventory_move_allow(info.from_stack, player, info)
        if ret ~= nil then return ret end
    end

    -- nothing is defined for this list name so just forget about it
    if not ItemExtensions.on_move._inventory_slot_groups[info.to_list] then return end

    local listgroups = ItemExtensions.on_move._inventory_list_groups[info.to_list]
    if listgroups then
        for i, groupname in ipairs(listgroups) do
            if (idef.groups[groupname] or 0) > 0 then return end
        end
    end

    local listslots = ItemExtensions.on_move._inventory_slot_groups[info.to_list]
    local slotgroups = listslots[info.to_index]

    -- nothing is defined for this index so just forget about it
    if not slotgroups then return end

    for i, groupname in ipairs(slotgroups) do
        if (idef.groups[groupname] or 0) > 0 then return end
    end

    -- return 0 will prevent any item from being moved
    return 0
end)
