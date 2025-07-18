# Item Extensions
API list:
```lua
itemdef = {
    -- just started wielding
    _on_select = function(itemstack, player) end, --> return ItemStack to modify or nil
    -- just stopped wielding
    _on_deselect = function(itemstack, player) end, --> return ItemStack to modify or nil
    -- every step while wielded
    _on_step = function(itemstack, player, dtime) end, --> return ItemStack to modify or nil
    -- every step whether wielded or not
    _on_inventory_step = function(itemstack, player, dtime, list_name, list_index) end,
    -- on this item moved to another index and/or list
    _on_inventory_move_allow = function(itemstack, player, info) end, --> return 0 to cancel or num of items to allow
    -- on this item moved to another index and/or list
    _on_inventory_moved = function(itemstack, player, info) end,
    -- before creating an item entity
    _on_drop = function(itemstack, player) end, --> return ==false to cancel
    -- after creating an item entity
    _on_dropped = function(itemstack, player, object) end,
    -- when in an inventory list that is registered as an equipment list (e.g. armor, accessories)
    _on_equipment_step = function(itemstack, player, dtime, list_name, list_index) end,
    --[[
        inventory_info = {
            stack = ItemStack, [to,from]_[list,index] = number|nil
        }
    --]]
    -- when first moved to equipment list
    _on_equipped = function(itemstack, player, inventory_info) end, --> void
    -- when moved from equipment list
    _on_unequipped = function(itemstack, player, inventory_info) end, --> void
}

ItemExtensions.on_move.bind_group_to_inventory_list(item_group_name, inventory_list_name)
ItemExtensions.on_move.bind_group_to_inventory_slot(item_group_name, inventory_list_name, list_index)

ItemExtensions.on_move.register_on_move_item("my_mod:my_item", function(itemstack, player, info) end)

ItemExtensions.wield.register_on_select(function(itemstack, player) end) --> return ItemStack to modify or nil
ItemExtensions.wield.register_on_deselect(function(itemstack, player) end) --> return ItemStack to modify or nil
ItemExtensions.wield.register_on_step(function(itemstack, player, dtime) end) --> return ItemStack to modify or nil
```
