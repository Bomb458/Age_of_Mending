
player_info = {}


function player_info.player_die()
end
function player_info.player_leave()
end
function player_info.player_join()
end

local function get_controls_blank(val)
  return {
    sneak = val,
    up    = val,
    down  = val,
    left  = val,
    right = val,
    jump  = val,
    aux1  = val,
    aux2  = val,
    dig   = val,
    place = val,
  }
end

local function get_shell()
  return {
    ctrl = get_controls_blank(false),
    just_released = {},
    just_pressed = {},
    since_pressed = get_controls_blank(0),
    since_released = get_controls_blank(0),
  }
end


function player_info.release(player, key)
  player_info[player].ctrl[key] = false
  player_info[player].just_released[key] = true
end
function player_info.press(player, key)
  player_info[player].ctrl[key] = true
  player_info[player].just_pressed[key] = true
end
-- function player_info.hold(player, key, dtime)
--   player_info[player].since_pressed[key] = player_info[player].since_pressed[key] + dtime
-- end
function player_info.reset_just_pressed(player)
  player_info[player].just_pressed = {}
  player_info[player].just_released = {}
end
function player_info.count_time_since_released(player, dtime)
  for key, is_key in pairs(player_info[player].ctrl) do


    if player_info[player].just_pressed[key] then
      player_info[player].since_pressed[key] = dtime
    end
    if player_info[player].just_released[key] then
      player_info[player].since_released[key] = dtime
    end

    player_info[player].since_pressed[key] = player_info[player].since_pressed[key] + dtime
    player_info[player].since_released[key] = player_info[player].since_released[key] + dtime
  end
end

function player_info.on_step(dtime)
  for _, player in pairs(minetest.get_connected_players()) do
    local name = player:get_player_name()
    if not player_info[name] then player_info[name] = get_shell() end
    local ctrl = player:get_player_control()

    -- keep track of how long it's been since you pressed a key
    -- do this now so it's a step behind the ctrl update
    player_info.count_time_since_released(name, dtime)

    player_info.reset_just_pressed(name)

    -- go through each key and compare them to the player's keys
    if ctrl then
      for key, oldval in pairs(player_info[name].ctrl) do

        -- if it's changes, say so
        if oldval ~= ctrl[key] then
          if oldval == false then
            player_info.press(name, key)
          elseif oldval == true then
            player_info.release(name, key)
          end
        -- if it's the same, count how long it's been the same
        elseif oldval == ctrl[key]
        and ctrl[key] then
          -- player_info.hold(name, key, dtime)
        end
      end
    end
  end
end

minetest.register_globalstep(player_info.on_step)

minetest.register_on_joinplayer(player_info.player_join)
minetest.register_on_leaveplayer(player_info.player_leave)
minetest.register_on_dieplayer(player_info.player_die)




local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
dofile(mod_path .. DIR_DELIM .. "debug.lua")

