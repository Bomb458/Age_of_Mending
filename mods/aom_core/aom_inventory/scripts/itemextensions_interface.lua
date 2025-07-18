
if not core.get_modpath("itemextensions") then return end

ItemExtensions.equipment.add_equipment_list("armor")
ItemExtensions.equipment.add_equipment_list("accessories")

ItemExtensions.on_move.bind_group_to_inventory_slot("armor_head", "armor", 1)
ItemExtensions.on_move.bind_group_to_inventory_slot("armor_chest", "armor", 2)
ItemExtensions.on_move.bind_group_to_inventory_slot("armor_legs", "armor", 3)
ItemExtensions.on_move.bind_group_to_inventory_slot("armor_boots", "armor", 4)
ItemExtensions.on_move.bind_group_to_inventory_slot("accessory", "accessories", 1)
ItemExtensions.on_move.bind_group_to_inventory_slot("necklace", "accessories", 2)
ItemExtensions.on_move.bind_group_to_inventory_slot("ring", "accessories", 3)
ItemExtensions.on_move.bind_group_to_inventory_slot("ring", "accessories", 4)