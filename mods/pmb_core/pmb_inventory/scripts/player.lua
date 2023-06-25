local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_inventory.player = {}

local inv = pmb_inventory.player

function pmb_inventory.get_itemslot_array(x, y, width, height, hotbar)
	local ret = ""
  local o = 0.250
  local p = 0.185
  for k = 0, height - 1, 1 do
    if hotbar and k == height - 1 then y = y + hotbar end
    for i = 0, width - 1, 1 do
      ret = ret .."image["..(x+i+0.025 - o/2)..","..(y+k-0.0 - p/2)..";"..(1+o)..","..(1+p)..";pmb_inv_itemslot_bg.png^[opacity:150]"
    end
	end
	return ret
end

inv.p = {}

inv.width = 10
inv.height = 4

local o_ = {x=6, y=1}
local function p(x,y)
  return tostring(x+o_.x) .. "," .. tostring(y + o_.y)
end

function pmb_inventory.player.init_hotbar(player)
  player:hud_set_hotbar_itemcount(inv.width)
  player:hud_set_hotbar_selected_image("pmb_inv_hotbar_select.png^[colorize:#603866:256")
  player:hud_set_hotbar_image("white.png^[colorize:#81507b:256")
  -- player:hud_set_flags({hotbar=false})
  inv.p[player] = {}
end

function pmb_inventory.player.set_size(width, height)
  inv.width = width
  inv.height = height
end

function pmb_inventory.player.get_formspec(offset, size)
  if offset==nil then offset = {x=0,y=0} end
  if size==nil then size = {x=10,y=4} end
  return (
    "bgcolor[#00000000]"..
    pmb_inventory.get_itemslot_array(offset.x, offset.y, inv.width, inv.height, 0.3)..
    "list[current_player;main;"..tostring(offset.x)..","..tostring(offset.y)..     ";"..(inv.width)..","..(inv.height-1)..";10]"..
    "list[current_player;main;"..tostring(offset.x)..","..tostring(0.3+offset.y+inv.height-1)..";"..(inv.width)..","..(1)..";]"..
    "listcolors[#66504f00;#554a6440]"..
    "background["..p(-0.5,-0.3)..";12,10;pmb_inv_bg.png^[opacity:200]"
  )
end

function pmb_inventory.player.get_armor(o)
  return (
    pmb_inventory.get_itemslot_array(o.x, o.y, 1, 4)..
    "list[current_player;armor;"..(o.x)..","..(o.y)..";1,4;]"..
    "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_head.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+1)..";1,1;pmb_inv_torso.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+2)..";1,1;pmb_inv_legs.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+3)..";1,1;pmb_inv_boots.png^[colorize:#33333344:255]"
  )
end

function pmb_inventory.player.get_accessories(o)
  return (
    pmb_inventory.get_itemslot_array(o.x, o.y, 1, 1)..
    "list[current_player;accessories;"..(o.x)..","..(o.y)..";1,1;]"..
    "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_backpack.png^[colorize:#33333344:255]"
    -- "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_ring.png^[colorize:#33333344:255]".. -- left out for now since there probably won't even be items for this
    -- "image["..(o.x)..","..(o.y+1)..";1,1;pmb_inv_ring.png^[colorize:#33333344:255]"..
    -- "image["..(o.x)..","..(o.y+2)..";1,1;pmb_inv_necklace.png^[colorize:#33333344:255]"
  )
end

function pmb_inventory.player.get_craft_menu(player)
  return (
    "size[22.00,10.0]"..
    pmb_inventory.player.get_armor({x=o_.x+0,y=o_.y+0})..
    pmb_inventory.player.get_accessories({x=o_.x+1,y=o_.y+0})..
    "list[current_player;accessories;1,0;1,4;]"..
    -- pmb_inventory.get_itemslot_array(o_.x+4, o_.y+0.5, 3, 3)..
    -- "list[current_player;craft;"..p(4,0.5)..";3,3;]"..
    -- "image["..p(7,1.5)..";2,1;pmb_inv_arrow.png]"..
    -- pmb_inventory.get_itemslot_array(o_.x+8, o_.y+1.5, 1, 1)..
    "list[current_player;craftpreview;"..p(8,1.5)..";1,1;]"..
    pmb_inventory.player.get_formspec({x=o_.x+0,y=o_.y+4.5})..
    pmb_inventory.tcraft_get_formspec(player))
end

local pl = {}
local _t = 0.1
minetest.register_globalstep(function(dtime)
  _t = _t - dtime
  if _t > 0 then return end
  _t = 1

  for i, player in pairs(minetest.get_connected_players()) do
    local new_spec = pmb_inventory.player.get_craft_menu(player)
    if string.len(new_spec) ~= string.len(pl[player] or "") then
      pl[player] = new_spec
      player:set_inventory_formspec(new_spec)
    end
  end
end)

minetest.register_on_joinplayer(function(player, last_login)
  player:set_inventory_formspec("")
end)
