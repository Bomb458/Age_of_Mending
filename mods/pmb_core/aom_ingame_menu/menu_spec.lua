local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

-- adds the usual default vals to the formspec
local function add_default(fs)
    table.insert(fs, "formspec_version[6]")
    table.insert(fs, "size[24.00,12.0]")
    table.insert(fs, "listcolors[#00000000;#00000000;#00000000;#111;#eee]")
    table.insert(fs, "bgcolor[#00000000]")
    -- table.insert(fs, "bgcolor[#000000a0]")
    table.insert(fs, "style_type[item_image_button;bgcolor=#fff;bgcolor_hovered=#fff;bgcolor_pressed=#fff]")
    table.insert(fs, "style_type[item_image_button;textcolor=#8c3f5d;border=false]")
end


-- MAIN MENU
aom_igm.register_page_process("main", function(player, pagename, fs)
    add_default(fs)
    -- main menu title
    table.insert(fs, "box[10,0;4,12;#111111e0]")
    table.insert(fs, "label[11.2,2.4;Player Menu]")
    table.insert(fs, "image[9.6,0.2;4.8,2.0;aom_igm_title.png]")
    -- main buttons
    table.insert(fs, "container[12,4]")
    table.insert(fs, "button[-3,0;6,1;settings;"..S("settings").."]")
    table.insert(fs, "container_end[]")
end)

aom_igm.register_page_action("main", function(player, pagename, fields)
    if fields.settings then
        aom_igm.show_page(player, "settings")
    end
end)


local type_colors = {
    boolean = "#f58",
    number = "#4af",
    string = "#2f5",
}

-- SETTINGS MENU
aom_igm.register_page_process("settings", function(player, pagename, fs)
    aom_igm.check_player(player)
    local pi = aom_igm.player_meta[player]

    add_default(fs)

    table.insert(fs, "box[5,0;13,12;#111111e0]")
    -- back buttons
    table.insert(fs, "button[5.1,0.1;1.8,1;back;"..S("back").."]")

    -- SETTINGS label
    table.insert(fs, "label[8,1.2;These are local to your player character on this world and are sent to the server.]")
    table.insert(fs, "style_type[label;font_size=*0.8;textcolor=#aaa]")
    table.insert(fs, "label[5.2,1.75;Inputting an invalid value]")
    table.insert(fs, "label[5.2,2;will reset it to its default value.]")
    table.insert(fs, "style_type[label;font_size=*2;textcolor=#fea;font=bold]")
    table.insert(fs, "label[8,0.7;PLAYER SETTINGS]")

    local maxscroll = #aom_igm.registered_settings_array * 10 - 60
    -- scroll container
    table.insert(fs, "scrollbaroptions[arrows=hide;smallstep=10"..
        ";thumbsize=100;max="..tostring(maxscroll).."]")
    table.insert(fs, "box[8.5,1.5;8,10;#333333c0]")
    table.insert(fs, "scroll_container[8.5,1.5;8,10;scroll;vertical;0.1]")

    table.insert(fs, "style_type[label;font_size=*0.8;textcolor=#ddd;font=normal]")

    local last_col = "#ddd"

    local y = 0.5
    for i, settingindex in ipairs(aom_igm.registered_settings_array) do
        local def = settingindex.def
        local settingname = settingindex.name
        local currentval = aom_igm.get_setting(player, settingname)
        -- table.insert(fs, "")
        -- color based on type
        local col = type_colors[def.type] or "#ddd"
        if col ~= last_col then
            table.insert(fs, "style_type[label;textcolor="..col.."]")
        end
        table.insert(fs, "label[1,"..tostring(y+0.3)..";"..def.type.."]")
        table.insert(fs, "field[2,"..tostring(y)..";5,0.5;"..settingname..";"..settingname..";"..tostring(currentval).."]")
        table.insert(fs, "field_close_on_enter["..settingname..";false]")
        if pi.last_setting_set == settingindex.name then
            table.insert(fs, "image[7.2,"..tostring(y)..";0.5,0.5;aom_igm_tick.png]")
        end
        y = y + 1
    end

    table.insert(fs, "scroll_container_end[]")
    table.insert(fs, "scrollbar[8,1.5;0.5,10;vertical;scroll;"..tostring(pi.last_scroll or 0).."]")
end)

aom_igm.register_page_action("settings", function(player, pagename, fields)
    if fields.back then
        aom_igm.show_page(player, "main")
    end
    fields.back = nil
    aom_igm.check_player(player)
    local pi = aom_igm.player_meta[player]

    if fields.scroll then
        local scroll = minetest.explode_scrollbar_event(fields.scroll)
        pi.last_scroll = ((scroll.type == "CHG") and scroll.value) or pi.last_scroll
    end

    for field, value in pairs(fields) do
        local setting = aom_igm.registered_settings[field]
        if (value ~= nil) and (setting ~= nil) then
            aom_igm.set_setting(player, field, value)
        end
    end

    if fields.key_enter then
        pi.last_setting_set = fields.key_enter_field
        aom_igm.show_page(player, pagename)
    end
end)

-- debug
-- minetest.register_on_joinplayer(function(player, last_login)
--     aom_igm.show_page(player, "main")
-- end)
