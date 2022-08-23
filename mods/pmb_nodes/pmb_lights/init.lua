
local torch = {
  width = 2 / 16,
  height = 10 / 16,
}

pmb_lights = {}

function pmb_lights.on_place_torch(pos, placer, itemstack, pointed_thing)
  if placer:is_player() and player_info[placer:get_player_name()] and player_info[placer:get_player_name()].ctrl.sneak then
  else
    pmb_util.rotate_and_place_against(pos, placer, itemstack, pointed_thing, {offset = 0, copy_same_node = true, vflip = false})
  end
end


minetest.register_node("pmb_lights:torch", {
    description = "torch",
    light_source = 14,
		drawtype = "nodebox",
		walkable = false,
    paramtype2 = "facedir",
    tiles = {"pmb_lights_torch_top.png", "pmb_lights_torch.png",},
		node_box = {
			type = "fixed",
			fixed = {
        -torch.width/2, -0.5, -torch.width/2,
        torch.width/2, -0.5 + torch.height, torch.width/2,},
		},
    groups = { oddly_breakable_by_hand = 3, deco_block = 1, instant_break = 1 },
    on_punch = function (pos, node, puncher)
      minetest.dig_node(pos)
      minetest.add_item(pos, {node.name})
    end,
    after_place_node = pmb_lights.on_place_torch,
})