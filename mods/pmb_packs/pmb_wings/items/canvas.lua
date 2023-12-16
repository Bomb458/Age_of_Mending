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
    _on_unequipped = function(itemstack, player, info)
        return pmb_wings.on_unequipped(itemstack, player)
    end,

    _cooldown = 5,

    _wings_params = {
        max_speed = 60,
        gravity = 0.7,
        max_acceleration = 6,
        deceleration = 0.021,
        auto_pitch_up = 0.3,

        fall_bonus = 0.6, -- how much accel per pos.y fallen
        climb_penalty = 0.1, -- how much to slow down per pos.y climbed
        -- lift_factor = 0.2,
        lift_max = 0.9,
        lift_min = 0.4,
        start_mult_y = 2, -- for each vel.y
        start_mult_vel = 2, -- for each length(vel)
        low_speed_threshold = 40,
        low_speed_bonus = 1,

        pitch_acc = 0.0, -- how much accel per dir.y down
        pitch_acc_bonus = -0.1, -- how much accel per dir.y down
        pitch_up_penalty = 0.5,
        lift_resistance = 0.94, -- resists lift, but doesn't affect inertia
        yaw_deceleration = 0.35, -- per half rotation (pi)
        yaw_deceleration_threshold = 1.3, -- radians per sec, under this, yaw decel is x / 10
        slingshot_allow = true, -- allows sprint + rclick to slingshot the player
        -- slingshot_speed = 40, -- overrides speed after slingshot
        slingshot_velocity = 30, -- how much actuall vel to add when starting slingshot; how far up you fling
        slingshot_delay = 3, -- max amount of time before cancelling slingshot
        slingshot_vel_threshold = -8, -- vel.y < this --> start flying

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


