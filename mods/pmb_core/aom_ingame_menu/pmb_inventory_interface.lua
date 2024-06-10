


pmb_inventory.register_formspec_process("crafting", "pmb_inventory:main", function(flags)
    if not minetest.get_modpath("aom_igm") then return end
    return "button[10,1;3,1;aom_igm_open;"..("player menu").."]"..
    pmb_inventory.get_9patch(10-0.5, 1-0.5, 4, 2, pmb_inventory.get_bg9patch_texture("#8e6e59"), "false", "32")
end)

pmb_inventory.register_on_formspec_action("", "aom_igm_open", function(player, formname, fields)
    aom_igm.show_page(player, "main")
    return true
end)

