local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

function pmb_wings.get_velocity_from_gradient(vel, look_dir)
end

local pl = {}
function pmb_wings.check_player(player)
    if not pl[player] then
        pl[player] = {
            last_pos = player:get_pos(),
            last_speed = 0,
            last_ctrl = {},
        }
    end
end


local wings_default_params = {
    max_speed = 40,
    pitch_acc = 0.9, -- how much accel per dir.y down
    pitch_acc_bonus = 0.3, -- pretends you're facing lower
    fall_bonus = 6, -- how much accel per pos.y fallen
    climb_penalty = 0.0, -- how much to slow down per pos.y climbed
    deceleration = 0.03, -- how much to slow down all the time, basically inefficiency
    featherfall = 0.0, -- how much to slow faling all the time
    auto_pitch_up = 0.2,
    inertia = 0.98,
    gravity = 0.2,
}

local function lerp(a, b, f)
    return (
        a + ((b-a) * f)
    )
end

-- allow other mods / files access to the info about flight here
function pmb_wings.get_player_info(player)
    return pl[player]
end

function pmb_wings.on_unequipped(itemstack, player)
    itemstack = pmb_wings.to_walking(itemstack, player)
    pl[player] = nil
    return itemstack
end

function pmb_wings.on_equipped(itemstack, player)
    pmb_wings.check_player(player)
    itemstack = pmb_wings.to_walking(itemstack, player)
    return itemstack
end

-- use raycast to test if on floor
local function get_is_on_floor(player)
    local pos = player:get_pos()
    local below = vector.offset(pos, 0, -0.2, 0)
    local ray = minetest.raycast(pos, below, false, false)
    for pointed_thing in ray do
        local ndef = minetest.registered_nodes[minetest.get_node(pointed_thing.under).name]
        if ndef and ndef.walkable then
            return true
        end
        return false
    end
    local ndef = minetest.registered_nodes[minetest.get_node(pos).name]
    if ndef and ndef.walkable then
        return true
    end
    return false
end

-- handle resetting everything to default
function pmb_wings.to_walking(itemstack, player)
    playerphysics.remove_physics_factor(player, "gravity", "pmb_wings:internal")
    local pi = pl[player]
    if pi and pi._wind_sound then
        minetest.sound_fade(pi._wind_sound, 20, 0)
        pi._wind_sound = nil
        pi.ctrl = {}
        pi.flying = false
    end
    pmb_util.unset_fov(player, "pmb_wings:fov")

    local idef = itemstack and itemstack:get_definition()
    if idef and idef._wings_on_land then
        itemstack = idef._wings_on_land(ItemStack(itemstack), player) or itemstack
    end
    -- minetest.log("walking")
    return itemstack
end

-- handle giving initial velocity and starting flight
function pmb_wings.to_flying(itemstack, player, gravity)
    local w = itemstack:get_definition()._wings_params
    local vel = player:get_velocity()
    pl[player].last_speed = vector.length(vel) * (w.start_mult_vel or 1) - (vel.y + 2) * (w.start_mult_vel or 1)
    playerphysics.add_physics_factor(player, "gravity", "pmb_wings:internal", gravity or 0.2)

    local idef = (itemstack and itemstack:get_definition())
    if idef and idef._wings_on_fly then
        itemstack = idef._wings_on_fly(ItemStack(itemstack), player) or itemstack
    end
    -- minetest.log("flying")
    return itemstack
end

-- make the screen have a speed FOV effect
local function handle_fov(w, player, dtime)
    if not minetest.get_modpath("pmb_util") then return end

    local speed = vector.length(player:get_velocity())
    local factor = (speed - 1) / (w.max_speed or 50)
    factor = math.min(1, math.max(0, factor))

    pmb_util.set_fov(player, {
        tag = "pmb_wings:fov",
        fov = 1 + factor * (w.max_fov or 0.3),
        is_multiplier = true,
        transition_time = 0.2,
    })
end
-- do wind sounds based on the item's def and player speed
local function handle_wind_sounds(w, player, dtime)
    local pi = pl[player]
    pi._wind_update = (pi._wind_update or 0) - dtime
    if pi._wind_update < 0 then pi._wind_update = pi._wind_update + 0.2
    else return end

    local speed = vector.length(player:get_velocity())
    local windfactor = (speed - 1) / (w.max_speed or 50)
    windfactor = math.min(1, math.max(0, windfactor))

    local gain = (windfactor - 0.1) * 0.3

    if not pi._wind_sound then
        pi._wind_sound = minetest.sound_play((w.sound_wind or "pmb_wings_wind"), {
            gain = 0.01,
            pitch = 1,
            to_player = player:get_player_name(),
            loop = true,
        })
    end
    minetest.sound_fade(pi._wind_sound, 0.8, math.max(0, gain))
    if pi._wind_sound and (gain <= 0) then pi._wind_sound = nil end
end

local function finish_slingshot(itemstack, player, dtime)
    local w = itemstack:get_definition()._wings_params
    local pi = pl[player]
    itemstack = pmb_wings.to_flying(itemstack, player, w.gravity)
    pi.flying = true
    pi.last_speed = w.slingshot_speed or pi.last_speed
    -- prevents checking ground
    -- pi.takeoff_grace = 0.9
    return itemstack
end

local function do_slingshot(itemstack, player, dtime)
    local w = itemstack:get_definition()._wings_params
    if pmb_combat.cooldown.get_mode(itemstack) == "" then
        itemstack = pmb_combat.cooldown.cooldown_start(itemstack, player)
        local pi = pl[player]

        if w.slingshot_velocity then
            local look_dir = player:get_look_dir()
            look_dir.y = (look_dir.y * 0.1) + 2
            look_dir = vector.normalize(look_dir)
            player:add_velocity(look_dir * (w.slingshot_velocity))
        end
        pi.slingshot_delay = (w.slingshot_delay or 1.5)
    end
    return itemstack
end

function pmb_wings.get_glide_velocity(w, player, dtime)
    pmb_wings.check_player(player)
    local pi = pl[player]

    local vel = player:get_velocity()

    local look_dir = player:get_look_dir()
    local pos = player:get_pos()
    local real_speed = vector.length(vel)

    local fall = pos.y - pi.last_pos.y

    local add_speed = pi.last_speed
    -------------------
    -- filters
    if w.fall_bonus and (fall < 0) then
        add_speed = add_speed - fall * w.fall_bonus
    end
    if w.low_speed_bonus and add_speed < (w.low_speed_threshold or 20) and (fall < 0) then
        local factor = 1
        add_speed = add_speed - fall * w.low_speed_bonus * factor
    end
    if w.climb_penalty and (fall > 0) then
        add_speed = add_speed - fall * w.climb_penalty
    end
    if w.pitch_acc then
        local pitch = look_dir.y - (w.pitch_acc_bonus or 0)
        if pitch < 0 then
            add_speed = add_speed + w.pitch_acc * -pitch
        end
    end
    if w.pitch_up_penalty then
        local pitch = look_dir.y - (w.pitch_acc_bonus or 0)
        if pitch > 0 then
            add_speed = add_speed + w.pitch_up_penalty * -pitch
        end
    end
    if w.yaw_deceleration then
        local yaw = minetest.dir_to_yaw(look_dir)
        local factor = ((yaw - (pi._last_yaw or yaw)) / 3.14) * w.yaw_deceleration
        if yaw - (pi._last_yaw or yaw) < w.yaw_deceleration_threshold * dtime then
            factor = factor * 0.02
        end
        add_speed = add_speed * (1-factor)
        pi._last_yaw = yaw
    end
    -- don't accelerate too fast
    if w.max_acceleration then
        if add_speed - pi.last_speed > w.max_acceleration then
            add_speed = pi.last_speed + w.max_acceleration
        end
    end
    -------------------
    add_speed = math.min(w.max_speed, add_speed)
    add_speed = math.max(0, add_speed)

    pi.last_speed = add_speed * (1 - (w.deceleration or 0) * dtime)

    local glide_dir = vector.new(
        look_dir.x,
        look_dir.y + w.auto_pitch_up,
        look_dir.z
    )


    local add_vel = glide_dir * (add_speed * dtime)

    if w.lift_resistance and (add_vel.y-1) > 0 then
        add_vel.y = (add_vel.y-1) * (1-w.lift_resistance) + 1
    end

    local take_vel = vel * -dtime

    if w.lift_factor then
        local speed_p = (add_speed / (w.max_speed or 100)) * (w.lift_factor or 0)
        speed_p = math.max(w.lift_min or 0.2, math.min(w.lift_max or 0.9, speed_p))
        take_vel.y = take_vel.y * speed_p
    end

    add_vel = add_vel + take_vel


    pi.last_pos = pos
    return add_vel
end

-- items will use this in their on_step
function pmb_wings.on_equipment_step(itemstack, player, dtime)
    if not player then return end
    pmb_wings.check_player(player)
    local pi = pl[player]

    local idef = itemstack:get_definition()
    if not idef then return end

    local w = idef._wings_params or wings_default_params

    local vel = player:get_velocity()

    -- test if should be flying or walking
    local is_on_floor = get_is_on_floor(player)
    local ctrl = player:get_player_control() or {}

    if not pi.takeoff_grace then
        if (vel.y < 0) and (not pi.flying) and (not is_on_floor)
        and (not pi.last_ctrl.jump) and ctrl and ctrl.jump then
            pi.flying = true
            itemstack = pmb_wings.to_flying(itemstack, player, w.gravity)
        elseif pi.flying and is_on_floor then
            pi.flying = false
            itemstack = pmb_wings.to_walking(itemstack, player)
        elseif is_on_floor and w.slingshot_allow then
            if ctrl.up and (ctrl.place and not pi.last_ctrl.place) and ctrl.aux1 then
                itemstack = do_slingshot(ItemStack(itemstack), player, dtime)
            end
        elseif (not pi.flying) and (pi.slingshot_delay ~= nil)
        and (vel.y < (w.slingshot_vel_threshold or -5)) then
            pi.slingshot_delay = nil
            itemstack = finish_slingshot(ItemStack(itemstack), player, dtime)
        end
    end

    if pi.takeoff_grace and pi.takeoff_grace > 0 then
        pi.takeoff_grace = pi.takeoff_grace - dtime
        if pi.takeoff_grace < 0 then pi.takeoff_grace = nil end
    end

    if pi.slingshot_delay and pi.slingshot_delay > 0 then
        pi.slingshot_delay = pi.slingshot_delay - dtime
        if pi.slingshot_delay < 0 then pi.slingshot_delay = nil end
    end

    pi.last_ctrl = ctrl

    if not pi.flying then return itemstack end

    if w.wind then
        handle_wind_sounds(w, player, dtime)
    end
    if w.fov then
        handle_fov(w, player, dtime)
    end

    local add_vel = pmb_wings.get_glide_velocity(w, player, dtime)
    player:add_velocity(add_vel)

    return itemstack
end






