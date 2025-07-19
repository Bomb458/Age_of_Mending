
if not core.get_modpath("itemextensions") then return end

itemextensions.equipment.add_equipment_list("armor")
itemextensions.equipment.add_equipment_list("accessories")

itemextensions.on_move.bind_group_to_inventory_slot("armor_head", "armor", 1)
itemextensions.on_move.bind_group_to_inventory_slot("armor_chest", "armor", 2)
itemextensions.on_move.bind_group_to_inventory_slot("armor_legs", "armor", 3)
itemextensions.on_move.bind_group_to_inventory_slot("armor_boots", "armor", 4)
itemextensions.on_move.bind_group_to_inventory_slot("accessory", "accessories", 1)
itemextensions.on_move.bind_group_to_inventory_slot("necklace", "accessories", 2)
itemextensions.on_move.bind_group_to_inventory_slot("ring", "accessories", 3)
itemextensions.on_move.bind_group_to_inventory_slot("ring", "accessories", 4)