local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

minetest.register_tool("pmb_wings:canvas", {
    description = S("Canvas Wings"),
    _tt_color = "#f0f",
    inventory_image = "pmb_wings_canvas.png",

    _on_equipment_step = function(itemstack, player, dtime)
        return pmb_wings.on_equipment_step(itemstack, player, dtime)
    end,
    _on_equipped = function(itemstack, player, info)
        if info and info.is_from_joining then return end
        minetest.sound_play("pmb_lantern_take_out", {
            gain = 0.14,
            object = player,
        })
        return pmb_wings.on_equipped(itemstack, player)
    end,
    _on_unequipped = function(player, itemstack, info)
        return pmb_wings.on_unequipped(itemstack, player)
    end,

    _wings_params = {
        max_speed = 60,
        gravity = 0.7,
        max_acceleration = 6,
        deceleration = 0.1,
        auto_pitch_up = 0.3,

        fall_bonus = 2, -- how much accel per pos.y fallen
        climb_penalty = 0.1, -- how much to slow down per pos.y climbed
        lift_factor = 3,

        pitch_acc = 0.1, -- how much accel per dir.y down
        pitch_acc_bonus = -0.1, -- how much accel per dir.y down
        pitch_up_penalty = 0.35,
        lift_resistance = 0.92, -- resists lift, but doesn't affect inertia
        yaw_deceleration = 0.35, -- per half rotation (pi)
        yaw_deceleration_threshold = 1.3, -- radians per sec, under this, yaw decel is x / 10

        wind = true,
        fov = true,
        max_fov = 0.3,
    },
    _wings_on_fly = function(itemstack, player)
        minetest.sound_play("pmb_wings_open", {
            gain = 0.9,
            object = player,
            pitch = 0.9 + math.random() * 0.1,
        })
    end,
    _wings_on_land = function(itemstack, player)
    end,

    groups = { wings = 1, armor_chest = 1 },
})

if minetest.get_modpath("pmb_tcraft") then
    pmb_tcraft.register_craft({
        output = "pmb_wings:canvas",
        items = {
            ["pmb_items:plant_fibre"] = 20,
        }
    })
end


