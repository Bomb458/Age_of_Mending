
local formspec =(
  "size[10,8]"..
  "image[6,1;2,1;pmb_inv_arrow.png]"..
  "list[current_player;main;0,3.5;10,3;10]".. -- main inv
  "list[current_player;main;0,7.25;10,1;]".. -- hotbar
  "list[current_player;craft;3,0;3,3;]"..
  "list[current_player;craftpreview;7,1;1,1;]"..
  "background[0,0;10,8;pmb_inv_bg.png;true]"..
  "listcolors[#66504f88;#f7e7da99]"
)

minetest.register_on_joinplayer(function(player)
  player:hud_set_hotbar_itemcount(10)
  player:set_inventory_formspec(formspec)
  local inv = player:get_inventory()
  inv:set_width("main", 10)
  inv:set_size("main", 10*4)
end)

