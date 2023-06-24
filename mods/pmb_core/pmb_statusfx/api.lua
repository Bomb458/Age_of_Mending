local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

local sfx = pmb_statusfx.registered_status_effects
local pl = pmb_statusfx.player_effects

local function is_valid_player(name)
    if minetest.player_exists(name) then
        local player = minetest.get_player_by_name(name)
    end
end

function pmb_statusfx.register_status(name, def)
    sfx[name] = def
end


local messages = {
    "            hey you, you're finally awake...",
    "            you were trying to cross the border, weren't you",
    "            just like us, and that thief over there",
}
pmb_statusfx.register_status("awakening", {
    ----
    fx_allow_player = true,
    fx_allow_object = true,
    -- if true, counts down one stack then the next, rather than all of them, allows stacking time up infinitely
    fx_only_tick_once = false,
    fx_only_apply_once = true,
    fx_timeout_individual = true,
    ----
    on_apply_player = function(object, count, meta)
        minetest.chat_send_all("started")
        meta.next_trigger = meta.time - 1
        meta.next_message = (meta.next_message or 1)
        return true -- false to prevent apply
    end,
    on_remove_player = function(object, count, meta)
        return false -- true to prevent remove
    end,
    on_timeout_player = function(object, count, meta)
        minetest.chat_send_all("hmmm ended yes yes")
        return false -- true to reset timer
    end,
    on_step_player = function(object, count, meta, dtime)
        minetest.chat_send_all(dump(meta))
        if meta.next_trigger and meta.time
        and meta.time < meta.next_trigger then
            minetest.chat_send_player(object:get_player_name(), messages[meta.next_message or 1] or "")
            meta.next_trigger = meta.next_trigger - 1
            meta.next_message = (meta.next_message or 1) + 1
        end
        return false -- true to remove
    end,
    ----
    on_apply_object = function(object, count, meta)
        return true -- false to prevent apply
    end,
    on_remove_object = function(object, count, meta)
        return false -- true to prevent remove
    end,
    on_timeout_object = function(object, count, meta)
        return false -- true to reset timer
    end,
    on_step_object = function(object, count, meta, dtime)
        return false -- true to remove
    end,
    ----
})

local function check_player_status_effect(name, status_name)
    if not pl[name] then pl[name] = {} end
    if not pl[name][status_name] then
        pl[name][status_name] = {
            longest_duration = 0,
            stack = {}
        }
    end
end

function pmb_statusfx.apply_status(object, status_name, duration, params)
    local sdef = sfx[status_name]
    if not sdef then
        minetest.log("warning", "No status with name "..dump(status_name))
        return false end

    local husk = {
        time = duration or 1
    }
    if minetest.is_player(object) then
        local name = object:get_player_name()
        check_player_status_effect(name, status_name)
        local stack = pl[name][status_name].stack
        stack[#stack+1] = husk

        local no_apply
        local meta = ((#stack > 0) and stack[1]) or {}
        if #stack == 1 or not sdef.fx_only_apply_once then
            no_apply = sdef.on_apply_player(object, #stack, meta)
            if no_apply then
                stack[#stack] = nil
            end
        end

        if not no_apply then
            if pl[name][status_name].longest_duration < duration then
                pl[name][status_name].longest_duration = duration
            end
            pmb_statusfx.hud.add_hud(object, status_name)
        end
    else
        local ent = object:get_luaentity()
        local can_save_static = (ent._pmb_staticdata_load_list ~= nil)
        if can_save_static then
            ent._pmb_staticdata_load_list[#ent._pmb_staticdata_load_list+1] = "_pmb_status_effects"
        end

        if not ent._pmb_status_effects then ent._pmb_status_effects = {} end
        if not ent._pmb_status_effects[status_name] then
            ent._pmb_status_effects[status_name] = {longest_duration = 0, stack={}}
        end

        local stack = ent._pmb_status_effects[status_name].stack
        stack[#stack+1] = husk

        local no_apply
        local meta = ((#stack > 0) and stack[1]) or {}
        if #stack == 1 or not sdef.fx_only_apply_once then
            no_apply = sdef.on_apply_player(object, #stack, meta)
            if no_apply then
                stack[#stack] = nil
            end
        end

        if not no_apply then
            if ent._pmb_status_effects[status_name].longest_duration < duration then
                ent._pmb_status_effects[status_name].longest_duration = duration
            end
        end

        minetest.log("warning", "Effects on non-player entities not implemented.")
    end
end

local function fix_stack_meta(stack, meta)
    if #stack > 0 and stack[1] ~= nil then
        local time = stack[1].time
        stack[1] = meta
        stack[1].time = time
    end
end

function pmb_statusfx.player_has_status(player, status_name)
    local pi = pl[player:get_player_name()]
    if pi and pi[status_name] and #pi[status_name].stack > 0 then
        return true
    else
        return false
    end
end

local _timer = 2
function pmb_statusfx.on_step(dtime)
    -- tick all effects for players
    for player_name, nss in pairs(pl) do
        local player = minetest.get_player_by_name(player_name)
        if not player then goto continue end
        for status_name, status_data in pairs(pl[player_name]) do
            pl[player_name][status_name].longest_duration = pl[player_name][status_name].longest_duration - dtime
            local stack = status_data.stack
            local count = #stack
            local sdef = sfx[status_name]
            if not sdef then
                pl[player_name][status_name] = nil
                minetest.log("warning", "Removing status effect save data for "..status_name.." because there is no definition for it")
                goto continue2
            end

            local meta = ((#stack > 0) and stack[1]) or {}

            local to_remove
            if sdef.on_step_player and count > 0 then
                to_remove = sdef.on_step_player(player, count, meta, dtime)
            end

            local rem = {}
            for i=1, #stack do
                if sdef.fx_only_tick_once == true and i > 1 then break end

                stack[i].time = stack[i].time - dtime
                if stack[i].time <= 0 then
                    if i == 1 and stack[2] ~= nil then
                        local t = stack[2].time
                        stack[2] = table.copy(meta)
                        stack[2].time = t
                    end
                    rem[#rem+1] = i
                    if sdef.fx_timeout_individual then
                        sdef.on_timeout_player(player, count, meta)
                    end
                end
            end

            for k,i in ipairs(rem) do
                table.remove(stack, i)
                if #stack == 0 then
                end
            end

            if (not sdef.fx_timeout_individual) and count ~= #stack and #stack == 0 then
                sdef.on_timeout_player(player, count, meta)
                pmb_statusfx.hud.remove_hud(player, status_name)
            end
            ::continue2::
        end
        -- update the hud
        pmb_statusfx.hud.update_hud(player)

        ::continue::
    end

    if _timer < 0 then
        world_storage:set_key("pmb_statusfx", "playerdata", pl, {timeout=0})
        _timer = 5
    else
        _timer = _timer - dtime
    end
end

local function tick_entities(dtime)
    for j, object in ipairs(minetest.get_objects_in_area(vector.new(-30912,-30912,-30912), vector.new(30927,30927,30927))) do
        local ent = object:get_luaentity()
        if ent and ent._pmb_status_effects then
            for status_name, status_data in pairs(ent._pmb_status_effects) do
                local stack = status_data.stack
                local count = #stack
                local sdef = sfx[status_name]
                if not sdef then
                    ent._pmb_status_effects[status_name] = nil
                    minetest.log("warning", "Removing status effect save data for "..status_name.." because there is no definition for it")
                    goto continue
                end

                local meta = ((#stack > 0) and stack[1]) or {}

                local to_remove
                if sdef.on_step_object and count > 0 then
                    to_remove = sdef.on_step_object(object, count, meta, dtime)
                end

                local rem = {}
                for i=1, #stack do
                    if sdef.fx_only_tick_once == true and i > 1 then break end

                    stack[i].time = stack[i].time - dtime
                    if stack[i].time <= 0 then
                        if i == 1 and stack[2] ~= nil then
                            local t = stack[2].time
                            stack[2] = table.copy(meta)
                            stack[2].time = t
                        end
                        rem[#rem+1] = i
                        if sdef.fx_timeout_individual then
                            sdef.on_timeout_object(object, count, meta)
                        end
                    end
                end

                for k,i in ipairs(rem) do
                    table.remove(stack, i)
                    if #stack == 0 then
                    end
                end

                if (not sdef.fx_timeout_individual) and count ~= #stack and #stack == 0 then
                    sdef.on_timeout_object(object, count, meta)
                    pmb_statusfx.hud.remove_hud(object, status_name)
                end

                ent._pmb_status_effects[status_name] = status_data
                ::continue::
            end
        end
    end
end

minetest.register_globalstep(function(dtime)
    pmb_statusfx.on_step(dtime)
    tick_entities(dtime)
    -- error(dump(pl))
end)

-- minetest.register_on_joinplayer(function(player, last_login)
--     pmb_statusfx.apply_status(player, "awakening", 6, {})
-- end)

