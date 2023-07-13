
local pl = world_storage.get("gm_windmills", "playerdata") or {}
local active_players = {}

pmb_gamemodes.add_gamemode_tags("gm_windmills", {
    inventory = true,
    replace_inventory = true,
    persistent_inside_inventory = false,
    replace_stats = true,
    crafting = true,
    damage = true,
    visible_to_mobs = true,
})

local formspec_get = {
    ["confirm_start"] = function(player)
        return
        "size[24.00,12.0]"..
        "listcolors[#66504f00;#554a6440]"..
        "bgcolor[#00000000]"..
        -- "background[1,1;12,10;pmb_inv_bg.png^[opacity:200]"..
        "style_type[image_button;bgimg=blank.png;bgimg_hovered=blank.png]"..
        "style_type[image_button;border=false]"..
        "image[0,0;8,8;gm_windmills_icon.png]"..
        "label[6.5,0.5;WARNING!]"..
        "label[6.5,1.0;THIS GAMEMODE IS MORE OR LESS UNTESTED.]"..
        "label[6.5,1.5;YOU MIGHT LOSE YOUR ITEMS OR GET TRAPPED SOMEWHERE!]"..
        "image_button[1.3,7.5;4,1;gm_windmills_button_start.png;".."start".."; Start]"
    end,
    ["confirm_leave"] = function(player)
        return
        "size[8.00,5.0]"..
        "listcolors[#66504f00;#554a6440]"..
        "bgcolor[#00000000]"..
        "style_type[image_button;bgimg=blank.png;bgimg_hovered=blank.png]"..
        "style_type[image_button;border=false]"..
        "label[2.0,1.5;Are you sure you want to leave?]"..
        "image_button[2,2;4,1;gm_windmills_button_start.png;".."leave".."; Confirm]"
    end,
}

function gm_windmills.request_joinplayer(player)
    local name = player:get_player_name()
    minetest.show_formspec(name, "gm_windmills:confirm_start", formspec_get.confirm_start(player))
end
function gm_windmills.request_leaveplayer(player)
    local name = player:get_player_name()
    minetest.show_formspec(name, "gm_windmills:confirm_leave", formspec_get.confirm_leave(player))
end

function gm_windmills.move_player_to_outside_gamemode(player)
    local name = player:get_player_name()
    repeat
        if not pl[name] then
            minetest.chat_send_player(name, "Uhoh, there's a problem. We don't have your starting position, so when leaving\
            this gamemode, you're likely to end up somewhere unsafe. Good luck!")
            player:set_pos(vector.new(0, 40, 0))
            -- pmb_gamemodes.set_gamemode(player, "survival")
            pmb_statusfx.apply_status(player, "featherfalling", 30)
            break
        end

        if pl[name] and pl[name].outside_pos then
            player:set_pos(pl[name].outside_pos)
            pmb_statusfx.apply_status(player, "featherfalling", 3)
            break
        end
    until true

    pmb_gamemodes.set_gamemode(player, "survival")

    pl[name] = nil
    active_players[player] = nil
    world_storage.set("gm_windmills", "playerdata", pl)
    world_storage.save("gm_windmills")
end

function gm_windmills.move_player_to_start(name)
    repeat
        local player = minetest.get_player_by_name(name)
        if not player then break end

        if pmb_gamemodes.get_gamemode(player) ~= "gm_windmills" then
            pl[name].outside_pos = player:get_pos()
            pmb_gamemodes.set_gamemode(player, "gm_windmills")
        end

        local to_pos = gm_windmills.game_origin
        to_pos.y = to_pos.y + 10
        player:set_pos(to_pos)
        pmb_statusfx.apply_status(player, "featherfalling", 3)
    until true
end

function gm_windmills.move_all_players_to_start()
    gm_windmills.generate_islands()
    gm_windmills.gamestate = "lobby"
    for name, def in pairs(pl) do
        gm_windmills.move_player_to_start(name)
    end
end

local function check_has_players()
    local has_players = false
    for player, info in pairs(active_players) do
        has_players = true
        break
    end
    if not has_players then
        gm_windmills.gamestate = "waiting"
    end
end

function gm_windmills.progress_game_state()
    if gm_windmills.gamestate == "waiting" then
        gm_windmills.gamestate = "generating"
        minetest.delete_area(gm_windmills.minp, gm_windmills.maxp)
        gm_windmills.regenerate(math.random(30000), gm_windmills.progress_game_state)
    elseif gm_windmills.gamestate == "generating" then
        gm_windmills.gamestate = "lobby"
        gm_windmills.move_all_players_to_start()
    elseif gm_windmills.gamestate == "lobby" then
        gm_windmills.gamestate = "active"
    elseif gm_windmills.gamestate == "active" then
        gm_windmills.gamestate = "end_of_game"
    end

    check_has_players()
end



pmb_util.formspec_actions.register_on_form_fields("gm_windmills:confirm_start", function(player, formname, fields)
    if fields and fields.start then
        local name = player:get_player_name()
        pl[name] = {}
        active_players[player] = {}
        world_storage.set("gm_windmills", "playerdata", pl)
        world_storage.save("gm_windmills")

        minetest.chat_send_player(name, "Joining...")
        if gm_windmills.gamestate == "waiting" then
            gm_windmills.progress_game_state()
        end
        minetest.close_formspec(player:get_player_name(), formname)
    end
end)

pmb_util.formspec_actions.register_on_form_fields("gm_windmills:confirm_leave", function(player, formname, fields)
    if fields and fields.leave then
        gm_windmills.move_player_to_outside_gamemode(player)
        minetest.close_formspec(player:get_player_name(), formname)
        check_has_players()
    end
end)

pmb_util.formspec_actions.register_on_form_fields("gm_windmills:end_of_game", function(player, formname, fields)
    if fields and fields.leave then
        gm_windmills.move_player_to_outside_gamemode(player)
        minetest.close_formspec(player:get_player_name(), formname)
        check_has_players()
    end
end)



minetest.register_on_joinplayer(function(player, last_login)

    if pmb_gamemodes.get_gamemode(player) == "gm_windmills" then
        gm_windmills.move_player_to_outside_gamemode(player)
        check_has_players()
        return
    end

    local name = player:get_player_name()
    if pl[name] then
        gm_windmills.move_player_to_outside_gamemode(player)
        check_has_players()
    end
end)

minetest.register_on_respawnplayer(function(player, reason)

    if pmb_gamemodes.get_gamemode(player) == "gm_windmills" then
        gm_windmills.move_player_to_outside_gamemode(player)
        check_has_players()
        return true
    end

    local name = player:get_player_name()
    if pl[name] then
        gm_windmills.move_player_to_outside_gamemode(player)
        check_has_players()
        return true
    end
end)

minetest.register_chatcommand("windmills", {
    params = "",
    description = "windmills [join, leave]",
    privs = { interact = 1 },
    func = function(name, param)
        local player = minetest.get_player_by_name(name)

        local splitparam = string.split(param, " ", true)

        if splitparam[1] == "join" and not pl[name] then
            gm_windmills.request_joinplayer(player)
            return true, ""
        elseif splitparam[1] == "leave" and pl[name] then
            gm_windmills.request_leaveplayer(player)
            return true, ""
        end

        return false, "no"
    end
})

local function sqdist(p, o)
    return (
        (o.x - p.x) ^ 2 +
        (o.y - p.y) ^ 2 +
        (o.z - p.z) ^ 2
    )
end

-- minetest.register_globalstep(function(dtime)
--     for name, def in pairs(pl) do
--         repeat
--             local player = minetest.get_player_by_name(name)
--             if pmb_gamemodes.get_gamemode(player) == "gm_windmills" then break end
--             if not player then break end
--             local pos = player:get_pos()
--             local dist = sqdist(pos, gm_windmills.game_origin)
--             if dist < 100 * 100 then
                
--             end
--         until true
--     end
-- end)

pmb_gamemodes.register_on_start_gamemode("gm_windmills", function(player)
    player:set_clouds({
        height = gm_windmills.game_origin.y - 40,
        thickness = 20,
        color = "#ffffffaa",
        speed = {x=6, z=4}
    })
end)

pmb_gamemodes.register_on_end_gamemode("gm_windmills", function(player)
    player:set_clouds()
end)
