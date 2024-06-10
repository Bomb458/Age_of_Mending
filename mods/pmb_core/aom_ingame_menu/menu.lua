local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

aom_igm.registered_settings = {}
aom_igm.registered_settings_array = {}
aom_igm.registered_settings_by_category = {}
aom_igm.registered_pages = {}
aom_igm.registered_page_actions = {}

aom_igm.player_meta = {}
local pl = aom_igm.player_meta

function aom_igm.save_player(player)
    local meta = player:get_meta()
    meta:set_string("aom_igm:settings", minetest.serialize(pl[player].settings))
end

function aom_igm.check_player(player)
    if not pl[player] then
        local meta = player:get_meta()
        local deser = minetest.deserialize(meta:get_string("aom_igm:settings"), true)
        pl[player] = {
            settings = deser or {},
        }
        if deser then
            for i, v in pairs(pl[player].settings) do
                if not aom_igm.registered_settings[i] then
                    pl[player].settings[i] = nil
                end
            end
        end
        aom_igm.save_player(player)
    end
    return pl[player]
end


function aom_igm.get_setting(player, settingname)
    local setting = aom_igm.registered_settings[settingname]
    if not setting then return nil end
    local pi = aom_igm.check_player(player)
    local plval = pi.settings[settingname]
    if plval == nil then plval = setting.default end
    return plval
end

local function sanitise_value(value, val_type)
    if type(value) == val_type then return value end
    if val_type == "number" then return tonumber(value) end
    if val_type == "boolean" then return (value == "true") or not (value == "false") end
end

function aom_igm.set_setting(player, settingname, value)
    local setting = aom_igm.registered_settings[settingname]
    if not setting then return nil end
    local pi = aom_igm.check_player(player)
    if value ~= nil then
        value = sanitise_value(value, setting.type)
    end
    local old_value = pl[player].settings[settingname]
    pi.settings[settingname] = value
    aom_igm.save_player(player)

    local plval = pl[player].settings[settingname]
    if plval == nil then plval = setting.default end
    aom_igm.on_change_setting(player, settingname, plval, old_value)
end

-- if returns false, cancels as if not allowed to show this
-- callback(player, pagename, fs_table) --> false or nil
function aom_igm.register_page_process(pagename, callback)
    if not aom_igm.registered_pages[pagename] then aom_igm.registered_pages[pagename] = {} end
    table.insert(aom_igm.registered_pages[pagename], callback)
end

-- returns false if not allowed to show this formspec
function aom_igm.get_formspec(player, pagename)
    local calls = aom_igm.registered_pages[pagename]
    if not calls then return false end
    local fs = {}
    for i, callback in ipairs(calls) do
        local ret = callback(player, pagename, fs)
        if ret == false then return false end
    end
    return table.concat(fs, "")
end


-- interactions
minetest.register_on_player_receive_fields(function(player, formname, fields)
    if formname:sub(1,7) ~= "aom_igm" then return end
    local pagename = formname:split(":")[2] or ""
    local callbacks = aom_igm.registered_page_actions[pagename]
    if not callbacks then return end
    -- minetest.log(pagename)
    for i, callback in ipairs(callbacks) do
        callback(player, pagename, fields)
    end
end)


-- set up internal stuff
aom_igm.register_page_process("main", function(player, pagename, fs)
    table.insert(fs, "")
end)

-- callback(player, pagename, fields)
function aom_igm.register_page_action(pagename, callback)
    if not aom_igm.registered_page_actions[pagename] then aom_igm.registered_page_actions[pagename] = {} end
    table.insert(aom_igm.registered_page_actions[pagename], callback)
end


function aom_igm.register_setting(name, default)
    local t = type(default)
    aom_igm.registered_settings[name] = {type=t, default=default}
    table.insert(aom_igm.registered_settings_array, {name=name, def=aom_igm.registered_settings[name]})
end


aom_igm.registered_on_change_setting = {}
function aom_igm.register_on_change_setting(settingname, callback)
    if not aom_igm.registered_on_change_setting[settingname] then aom_igm.registered_on_change_setting[settingname] = {} end
    table.insert(aom_igm.registered_on_change_setting[settingname], callback)
end

function aom_igm.on_change_setting(player, settingname, new_value, old_value)
    for i, callback in ipairs(aom_igm.registered_on_change_setting[settingname] or {}) do
        callback(player, settingname, new_value, old_value)
    end
end


function aom_igm.show_page(player, pagename)
    local fs = aom_igm.get_formspec(player, pagename)
    if not fs then return false end
    minetest.show_formspec(player:get_player_name(), "aom_igm:" .. pagename, fs)
    return true
end

function aom_igm.sort_by_category()
    local cat = aom_igm.registered_settings_by_category
    for i, def in ipairs(aom_igm.registered_settings_array) do
        local catname = string.split(def.name, "_")[1] --(ΦωΦ)
        if not cat[catname] then cat[catname] = {} end
        table.insert(cat[catname], def)
    end
end

minetest.register_on_mods_loaded(aom_igm.sort_by_category)


minetest.register_chatcommand("menu", {
    params = "",
    description = S("Opens the in game menu with aom_igm"),
    privs = {},
    func = function(name, param)
        local player = minetest.get_player_by_name(name)
        if not aom_igm.show_page(player, "main") then
            return false, S("Not allowed to view that page, or page doesn't exist.")
        end
        return true, S("")
    end
})






