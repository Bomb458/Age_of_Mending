local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_tool("pmb_wings:canvas", {
    description = S("Canvas Wings"),
    _tt_color = "#f0f",
    inventory_image = "pmb_wings_canvas.png",

    on_secondary_use = function(itemstack, user, pointed_thing)
        local pi = pmb_wings.get_player_info(user)
    end,

    _on_equipment_step = function(itemstack, player, dtime)
        return pmb_wings.on_equipment_step(itemstack, player, dtime)
    end,
    _on_equipped = function(player, itemstack, info)
        pmb_wings.on_equipped(itemstack, player)
    end,
    _on_unequipped = function(player, itemstack, info)
        pmb_wings.on_unequipped(itemstack, player)
    end,

    _wings_params = {
        max_speed = 160,
        gravity = 0.7,
        max_acceleration = 15,
        deceleration = 0.0051,
        auto_pitch_up = 0.3,

        fall_bonus = 2, -- how much accel per pos.y fallen
        climb_penalty = 4, -- how much to slow down per pos.y climbed

        pitch_acc = 1, -- how much accel per dir.y down
        pitch_acc_bonus = -0.1, -- how much accel per dir.y down
    },

    groups = { wings = 1, armor_chest = 1 },
})




