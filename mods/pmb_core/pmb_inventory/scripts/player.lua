local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_inventory.player = {}

local inv = pmb_inventory.player

inv.p = {}

inv.width = 10
inv.height = 4

function pmb_inventory.player.update_hud()
  for _, player in pairs(minetest.get_connected_players()) do
    player:hud_change(inv.p[player].hotbar, "item", 5)
  end
end

function pmb_inventory.player.init_hotbar(player)
  player:hud_set_hotbar_itemcount(inv.width)
  player:hud_set_hotbar_selected_image("pmb_inv_hotbar_select.png")
  player:hud_set_hotbar_image("pmb_inv_hotbar_background.png^[opacity:0")
  -- player:hud_set_flags({hotbar=false})
  inv.p[player] = {}
  -- inv.p[player].hotbar = player:hud_add({
  --   hud_elem_type = "inventory",
  --   alignment = {x=0, y=0},
  --   position = {x=0.5, y=0.5},
  --   number = inv.width,
  --   item = 0,
  --   z_index = 1,
  --   text = "main",
  -- })
end

function pmb_inventory.player.set_size(width, height)
  inv.width = width
  inv.height = height
end

function pmb_inventory.player.get_formspec(offset, size)
  if offset==nil then offset = {x=0,y=0} end
  if size==nil then size = {x=10,y=4} end
  return (
    "list[current_player;main;"..tostring(offset.x)..","..tostring(offset.y)..     ";"..(inv.width)..","..(inv.height-1)..";10]"..
    "list[current_player;main;"..tostring(offset.x)..","..tostring(0.3+offset.y+inv.height-1)..";"..(inv.width)..","..(1)..";]"..
    "listcolors[#66504f88;#f7e7da99]"..
    "background[0,0;10,9;pmb_inv_bg.png;true]"
  )
end

function pmb_inventory.player.get_armor(offset)
  local o = offset
  return (
    "list[current_player;armor;"..(o.x)..","..(o.y)..";1,4;]"..
    "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_head.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+1)..";1,1;pmb_inv_torso.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+2)..";1,1;pmb_inv_legs.png^[colorize:#33333344:255]"..
    "image["..(o.x)..","..(o.y+3)..";1,1;pmb_inv_boots.png^[colorize:#33333344:255]"
  )
end

function pmb_inventory.player.get_accessories(offset)
  local o = offset
  return (
    "list[current_player;accessories;"..(o.x)..","..(o.y)..";1,1;]"..
    "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_backpack.png^[colorize:#33333344:255]"
    -- "image["..(o.x)..","..(o.y+0)..";1,1;pmb_inv_ring.png^[colorize:#33333344:255]".. -- left out for now since there probably won't even be items for this
    -- "image["..(o.x)..","..(o.y+1)..";1,1;pmb_inv_ring.png^[colorize:#33333344:255]"..
    -- "image["..(o.x)..","..(o.y+2)..";1,1;pmb_inv_necklace.png^[colorize:#33333344:255]"
  )
end

function pmb_inventory.player.get_craft_menu()
  return (
    "size[10,9]"..
    pmb_inventory.player.get_armor({x=0,y=0})..
    pmb_inventory.player.get_accessories({x=1,y=0})..
    -- "list[current_player;accessories;1,0;1,4;]"..
    "list[current_player;craft;4,0.5;3,3;]"..
    "image[7,1.5;2,1;pmb_inv_arrow.png]"..
    "list[current_player;craftpreview;8,1.5;1,1;]"..
    pmb_inventory.player.get_formspec({x=0,y=4.5}))
end
