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
        }
    end
end


local wings_default_params = {
    max_speed = 50,
    pitch_acc = 1, -- how much accel per dir.y down
    fall_bonus = 0.7, -- how much accel per pos.y fallen
    climb_bpenalty = 0.7, -- how much to slow down per dir.y up
    deceleration = 0.1, -- how much to slow down all the time
    featherfall = 0.05, -- how much to slow faling all the time
}


function pmb_wings.on_unequipped(itemstack, player)
    pl[player] = nil
end

function pmb_wings.on_equipped(itemstack, player)
    pmb_wings.check_player(player)
end

function pmb_wings.on_equipment_step(itemstack, player, dtime)
    if not player then return end
    pmb_wings.check_player(player)

    local idef = itemstack:get_definition()
    if not idef then return end

    local param = idef._wings_params or wings_default_params

    local pi = pl[player]
    local look_dir = player:get_look_dir()
    local vel = player:get_velocity()
    local pos = player:get_pos()

    local fall = pos.y - pi.last_pos.y

    local bonus_vel = 0
    if param.fall_bonus and fall < 0 then
        bonus_vel = bonus_vel + param.fall_bonus * fall * -1
    elseif fall >= 0 and param.climb_bpenalty then
        bonus_vel = bonus_vel + param.climb_bpenalty * fall
    end

    if param.pitch_acc then
        if look_dir.y < 0 then
            bonus_vel = bonus_vel + param.pitch_acc * look_dir.y * -1
        end
    end

    local glide_dir = vector.new(
        look_dir.x,
        look_dir.y + 0.3,
        look_dir.z
    )

    local add_vel = glide_dir * bonus_vel

    if param.deceleration then
        add_vel = add_vel - (vel * param.deceleration)
    end
    if param.featherfall then
        add_vel.y = math.max(add_vel.y, add_vel.y * param.featherfall)
    end

    player:add_velocity(add_vel)
end






