local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

pmb_gamemodes = {}
local pl = world_storage.get("pmb_gamemodes", "playerdata") or {}

local _on_start = {}
local _on_end = {}

local gamemode_tags = {}

local function check_player(playername)
    if not pl[playername] then
        pl[playername] = {
            gamemode = "survival",
            inv = {},
        }
    end
end

function pmb_gamemodes.register_on_start_gamemode(gamemode, func)
    if not _on_start[gamemode] then _on_start[gamemode] = {} end
    _on_start[gamemode][#_on_start[gamemode]+1] = func
end
function pmb_gamemodes.register_on_end_gamemode(gamemode, func)
    if not _on_end[gamemode] then _on_end[gamemode] = {} end
    _on_end[gamemode][#_on_end[gamemode]+1] = func
end


function pmb_gamemodes.start_gamemode(gamemode, player)
    for i, func in ipairs(_on_start[gamemode] or {}) do
        func(player)
    end
end
function pmb_gamemodes.end_gamemode(gamemode, player)
    for i, func in ipairs(_on_end[gamemode] or {}) do
        func(player)
    end
end


function pmb_gamemodes.set_gamemode(player, gamemode)
    local name = player:get_player_name()
    pmb_gamemodes.end_gamemode(pl[name].gamemode, player)
    pl[name].gamemode = gamemode
    pmb_gamemodes.start_gamemode(gamemode, player)
    world_storage.set("pmb_gamemodes", "playerdata", pl)
end
function pmb_gamemodes.get_gamemode(player)
    local name = player:get_player_name()
    return pl[name].gamemode
end


minetest.register_on_joinplayer(function(player, last_login)
    local name = player:get_player_name()
    check_player(name)
end)


function pmb_gamemodes.player_has_tag(player, tag)
    local name = player:get_player_name()
    local gm = pl[name].gamemode
    return (gamemode_tags[gm] or {})[tag]
end

function pmb_gamemodes.get_gamemode_tags(gamemode)
    return gamemode_tags[gamemode] or {}
end

function pmb_gamemodes.add_gamemode_tags(gamemode, tags)
    if not gamemode_tags[gamemode] then gamemode_tags[gamemode] = {} end
    for i, v in pairs(tags) do
        gamemode_tags[gamemode][i] = v
    end
end


pmb_gamemodes.add_gamemode_tags("survival", {
    inventory = true,
    crafting = true,
    damage = true,
    visible_to_mobs = true,
})
pmb_gamemodes.add_gamemode_tags("creative", {
    inventory = true,
    crafting = true,
    -- damage = false,
    -- visible_to_mobs = false,
})
pmb_gamemodes.add_gamemode_tags("deathmatch", {
    inventory = true,
    -- crafting = false,
    damage = true,
    visible_to_mobs = true,
})

