
player_sprint = {}

function player_sprint.to_walk(player)
  playerphysics.remove_physics_factor(player, "speed", "player_sprint")
end


function player_sprint.on_step(dtime)
  for _, player in pairs(minetest.get_connected_players()) do
    local ct = player_info.get(player)
    if not ct then return end
    if ct.just_pressed.aux1 and ct.can_sprint then
      playerphysics.add_physics_factor(player, "speed", "player_sprint", 2)
    elseif ct.just_released.aux1 then
      player_sprint.to_walk(player)
    end
  end
end

minetest.register_on_dieplayer(player_sprint.to_walk)
minetest.register_on_joinplayer(player_sprint.to_walk)

minetest.register_globalstep(player_sprint.on_step)
