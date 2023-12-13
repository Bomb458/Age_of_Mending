local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_tool("pmb_wings:canvas", {
    description = S("Canvas Wings"),
    _tt_color = "#f0f",
    inventory_image = "pmb_wings_canvas.png",

    on_secondary_use = function(itemstack, user, pointed_thing)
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
        max_speed = 50,
        pitch_acc = 0.3, -- how much accel per dir.y down
        pitch_acc_bonus = 0.7, -- pretends you're facing lower
        fall_bonus = 4, -- how much accel per pos.y fallen
        climb_penalty = 8, -- how much to slow down per pos.y climbed
        deceleration = 0.001, -- how much to slow down all the time, basically inefficiency
        -- featherfall = 0.0, -- how much to slow faling all the time
        auto_pitch_up = 0.2,
        inertia = 0.98,
        gravity = 0.2,
    },

    groups = { wings = 1, armor_chest = 1 },
})




