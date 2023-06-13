local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


world_setting = {}

function world_setting.set(key, val)
    return world_storage:set_key("world_setting", key, val)
end

function world_setting.get(key)
    return world_storage:get_key("world_setting", key)
end

minetest.register_chatcommand("wset", {
    params = "",
    description = S("sets a world setting; wset s key nil, wset n key 38.2, wset s key key some long sentence"),
    privs = { server = 1 },
    func = function(name, param)
        if not param then return false, "no" end
        local p = string.split(param, " ")
        --[1] option [2] key [3-9999] value
        if (not p) or #p < 2 then return false, "no" end

        local key = p[2]

        local raw_val = ""
        for i = 3, #p do
            raw_val = raw_val .. (p[i] or "")
        end

        if raw_val == "nil" then
            world_setting.set(key, nil)
        end

        local val
        if p[1] == "n" then
            val = tonumber(raw_val)
        elseif p[1] == "s" then
            val = raw_val
        else
            return false, "no"
        end

        world_setting.set(key, val)

        return true, "Set key " .. key .. " to " .. tostring(val)
    end
})
