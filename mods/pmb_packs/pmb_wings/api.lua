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
            last_speed = 0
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


function pmb_wings.on_unequipped(itemstack, player)
    pmb_wings.to_walking(player)
    pl[player] = nil
end

function pmb_wings.on_equipped(itemstack, player)
    pmb_wings.check_player(player)
    pmb_wings.to_walking(player)
end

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


function pmb_wings.to_walking(player)
    minetest.log("walking")
    playerphysics.remove_physics_factor(player, "gravity", "pmb_wings:internal")
end
function pmb_wings.to_flying(player, gravity)
    minetest.log("flying")
    pl[player].last_speed = vector.length(player:get_velocity()) * 0.1 + 0.5
    playerphysics.add_physics_factor(player, "gravity", "pmb_wings:internal", gravity or 0.2)
end


function pmb_wings.on_equipment_step(itemstack, player, dtime)
    if not player then return end
    pmb_wings.check_player(player)
    local pi = pl[player]

    local idef = itemstack:get_definition()
    if not idef then return end

    local param = idef._wings_params or wings_default_params

    local vel = player:get_velocity()

    local is_on_floor = get_is_on_floor(player)
    if (vel.y < 0) and (not pi.flying) and (not is_on_floor) then
        local ctrl = player:get_player_control()
        if ctrl and ctrl.jump then
            pi.flying = true
            pmb_wings.to_flying(player, param.gravity)
        end
    elseif pi.flying and is_on_floor then
        pi.flying = false
        pmb_wings.to_walking(player)
    end

    if not pi.flying then return end

    local look_dir = player:get_look_dir()
    local pos = player:get_pos()

    local fall = pos.y - pi.last_pos.y

    local bonus_vel = 0
    if param.fall_bonus and fall < 0 then
        bonus_vel = bonus_vel + param.fall_bonus * -fall
    elseif fall >= 0 and param.climb_penalty then
        bonus_vel = bonus_vel - param.climb_penalty * fall
    end

    if param.pitch_acc then
        local pitch = look_dir.y - (param.pitch_acc_bonus or 0)
        if pitch < 0 then
            bonus_vel = bonus_vel + param.pitch_acc * -pitch
        end
    end

    if param.inertia then
        local inertia = param.inertia
        if pi.last_speed < bonus_vel then
            inertia = inertia * 0.5
        end
        bonus_vel = (bonus_vel * (1-param.inertia)) + (pi.last_speed * param.inertia)
    end

    bonus_vel = math.max(0, bonus_vel)
    pi.last_speed = bonus_vel


    local glide_dir = vector.new(
        look_dir.x,
        look_dir.y + param.auto_pitch_up,
        look_dir.z
    )

    local add_vel = glide_dir * bonus_vel

    if param.deceleration then
        add_vel = add_vel - (vel * param.deceleration)
    end
    if param.featherfall then
        add_vel.y = add_vel.y + param.featherfall
    end

    pi.last_pos = pos

    local maxvel = (param.max_speed or 50)
    if vector.length(vel) > maxvel then
        add_vel = add_vel - (vel * 0.1)
    end

    player:add_velocity(add_vel)
end






