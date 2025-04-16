local mod_name = core.get_current_modname()
local mod_path = core.get_modpath(mod_name)
local S = core.get_translator(mod_name)

aom_warning = {}

local tmpstr = {
    "This game is in development. Breaking changes will happen, and will",
    "usually (but not guaranteed) be listed in the changelog:",
    "",
    "",
    "",
    "If in doubt, assume that updating to the next version will corrupt all",
    "worlds irreversably.",
    "",
    core.colorize("#f35", "The entire design and structure of the game may change without notice."),
}

local labels = ""

for i, substr in ipairs(tmpstr) do
    labels = labels.."label[7.5,"..(i * 0.3 + 4 - 0.3)..";"..substr.."]"
end

local formspec = table.concat({
    "formspec_version[6]",
    "size[24.0,12.0]",
    "no_prepend[]",
    "bgcolor[#00000000]",
    -- "box[6,0;12,12;#06060aff]",
    "image[6,0;12,12;bform_bg_opaque.png^[multiply:#000^(bform_bg_outline.png^[multiply:#555);28]",
    "style_type[image_button;bgimg=blank.png;bgimg_hovered=blank.png]",
    "style_type[image_button;border=false]",
    labels,
    "style_type[field;border=false;textcolor=#4d8]",
    "box[7.5,4.5;8.0,0.6;#111111e0]",
    "field[7.7,4.5;9,0.6;url;;https://codeberg.org/Age_of_Mending/Age_of_Mending/releases]",
    "field_close_on_enter[url;false]",
    "set_focus[start;true]",

    "style_type[label;font_size=*2]",
    "label[9.4,3.0;"..core.colorize("#fe5", "ALPHA VERSION").."]",

    "image_button[9.5,7;4,1;gm_windmills_button_start.png;","start","; Ok]",
})



if core.get_modpath("aom_settings") then
    aom_settings.register_setting("menu_show_alpha_warning", true, "Show alpha warning to new players")
end

local function show_warning(name)
    core.show_formspec(name, "aom_warning", formspec)
end

-- if this increments higher than the last version a player loaded, they get shown again
local last_show_version = 0

core.register_on_joinplayer(function(player, last_login)
    local disabled = core.get_modpath("aom_settings") and aom_settings.get_setting(nil, "menu_show_alpha_warning", true)
    local is_show = (not last_login)
    local meta = player:get_meta()
    local last_player_version = tonumber(meta:get_string("aom_warning:version")) or 0
    if last_player_version < last_show_version then
        meta:set_string("aom_warning:version", last_show_version)
        is_show = true
    end
    if (is_show) and (not disabled) then
        local name = player:get_player_name()
        show_warning(name)
        core.chat_send_player(name, "Welcome to Age of Mending! See licenses at " ..
        "https://codeberg.org/Age_of_Mending/Age_of_Mending")
        core.chat_send_player(name, "You may also see this warning again by sending the command "..core.colorize("#fea", "/alphawarning"))
    end
end)

aom_util.formspec_actions.register_on_form_fields("aom_warning", function(player, formname, fields)
    if fields.start then
        core.close_formspec(player:get_player_name(), formname)
    end
end)

core.register_chatcommand("alphawarning", {
    params = "",
    description = S("Opens the alpha warning you get when you join the first time."),
    privs = {},
    func = function(name, param)
        show_warning(name)
        return true
    end
})
