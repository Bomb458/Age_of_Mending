
local equipment_lists = {}

ItemExtensions.equipment = {}

ItemExtensions.equipment.equipment_lists = equipment_lists

function ItemExtensions.equipment.add_equipment_list(listname)
    equipment_lists[listname] = true
end

function ItemExtensions.equipment.remove_equipment_list(listname)
    equipment_lists[listname] = nil
end

function ItemExtensions.equipment.on_equipped(stack, player, info, idef)
    if idef and idef._on_equipped then
        idef._on_equipped(stack, player, info)
    end
end

function ItemExtensions.equipment.on_unequipped(stack, player, info, idef)
    if idef and idef._on_unequipped then
        idef._on_unequipped(stack, player, info)
    end
end

function ItemExtensions.equipment.is_equipped(itemstack, player, list_name, list_index)
	if not list_name then return false end
	return equipment_lists[list_name]
end

function ItemExtensions.equipment._test_and_call_equipment(stack, player, info, idef)
    if not idef then return end
    if idef._on_move_item then
        idef._on_move_item(stack, player, info)
    end

	local was_equipped = ItemExtensions.equipment.is_equipped(stack, player, info.from_list, info.from_index)
	local now_equipped = ItemExtensions.equipment.is_equipped(stack, player, info.to_list, info.to_index)

    if now_equipped and not was_equipped then
        ItemExtensions.equipment.on_equipped(stack, player, info, idef)
    elseif was_equipped and not now_equipped then
        ItemExtensions.equipment.on_unequipped(stack, player, info, idef)
    end
end
--TODO: make equipment unequip on logout
