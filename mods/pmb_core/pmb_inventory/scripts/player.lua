local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_inventory.player = {}

local inv = pmb_inventory.player

inv.width = 10
inv.height = 4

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
    "background[0,0;10,8;pmb_inv_bg.png;true]"
  )
end

function pmb_inventory.player.get_craft_menu()
  return [[
    size[10,8]
    image[6,1;2,1;pmb_inv_arrow.png]
    list[current_player;craft;3,0;3,3;]
    list[current_player;craftpreview;7,1;1,1;]
    ]] ..
    pmb_inventory.player.get_formspec({x=0,y=3.5})
end
