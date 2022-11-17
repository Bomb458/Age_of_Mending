
player_sprint = {}

function player_sprint.to_walk(player)
  playerphysics.remove_physics_factor(player, "speed", "player_sprint")
end


function player_sprint.on_step(dtime)
  for _, player in pairs(minetest.get_connected_players()) do
    local ct = player_info.get(player)
    if not ct then return end
    if (ct.just_pressed.aux1 or ct.just_pressed.up
     or ct.just_released.aux1 or ct.just_released.up) then
      if (not ct.is_sprinting) and ct.ctrl.up and ct.ctrl.aux1 and ct.can_sprint then
        local speed = 1.5
        playerphysics.add_physics_factor(player, "speed", "player_sprint", 1.5)
        ct.is_sprinting = true
        pmb_util.set_fov(player, {
            tag = "player_sprint",
            fov = 1.07,
            is_multiplier = true,
            transition_time = 0.1 })
      elseif ct.is_sprinting then
        player_sprint.to_walk(player)
        ct.is_sprinting = false
        pmb_util.unset_fov(player, "player_sprint")
      end
    end
  end
end

minetest.register_on_dieplayer(player_sprint.to_walk)
minetest.register_on_joinplayer(player_sprint.to_walk)

minetest.register_globalstep(player_sprint.on_step)
