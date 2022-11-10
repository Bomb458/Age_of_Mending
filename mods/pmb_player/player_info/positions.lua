

player_info.nodes_to_check = {
  feet = vector.new(0,   0,    0),
  head = vector.new(0,   1.5,  0),
  below = vector.new(0, -0.05, 0),
  above = vector.new(0,  2.05, 0),
}

function player_info.do_node_checks(player)
  local name = player:get_player_name()
  local pli = player_info.p[name]
  local pos = player:get_pos()
  for node, vect in pairs(player_info.nodes_to_check) do
    pli.nodes[node] = minetest.get_node(vector.add(pos, vect)).name
  end

  if minetest.get_item_group(pli.nodes["feet"], "liquid") ~= 0 then
    pli.in_liquid = true
  else
    pli.in_liquid = false
  end
end

function player_info.do_raycasts(player)
  local name = player:get_player_name()
  local pli = player_info.p[name]
  pli.has_collision_in_head_room = false

end

function player_info.positions_on_step(player, dtime)
  local name = player:get_player_name()
  local pli = player_info.p[name]
end

-- do last
function player_info.do_move_check(player)
  local name = player:get_player_name()
  local pli = player_info.p[name]
  pli.just_moved = pli.is_moving -- set to last step's is_moving
  pli.is_moving = (player:get_pos() ~= pli.last_pos)
  -- if current step is different to last step then it changed
  pli.just_moved = (pli.just_moved ~= pli.is_moving)
  -- call functions registered to this action
  if pli.just_moved then
    for i, func in pairs(player_info.on_moved) do
      func(player)
    end
  end
  pli.last_pos = player:get_pos()
end
