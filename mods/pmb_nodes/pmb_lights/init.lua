
local torch = {
  width = 2 / 16,
  height = 10 / 16,
}

minetest.register_node("pmb_lights:torch", {
    description = "torch",
    light_source = 14,
		drawtype = "nodebox",
    tiles = {"pmb_lights_torch_top.png", "pmb_lights_torch.png",},
		node_box = {
			type = "fixed",
			fixed = {
        -torch.width/2, -0.5, -torch.width/2,
        torch.width/2, -0.5 + torch.height, torch.width/2,},
		},
    groups = { oddly_breakable_by_hand = 1 },
})