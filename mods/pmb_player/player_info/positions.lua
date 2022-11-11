

player_info.nodes_to_check = {
  feet = vector.new(0,   0,    0),
  head = vector.new(0,   1.05,  0),
  below = vector.new(0, -0.55, 0),
  above = vector.new(0,  1.55, 0),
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
  local eye_height = player:get_eye_offset()[1]
  local spos = player:get_pos()
  spos = vector.offset(spos, 0, 1.1, 0)
  -- spos = vector.add(spos, eye_height)
  local epos = vector.offset(spos, 0, 0.05, 0)
  local ray = minetest.raycast(spos, epos, false, true)
  for pointed_thing in ray do
    if pointed_thing.type == "node" then
      local node = minetest.get_node(pointed_thing.under)
      local def = minetest.registered_nodes[node.name]
      if def.walkable then
        minetest.log("testing")
        pli.has_collision_in_head_room = true
        break
      end
    end
  end
end

function player_info.positions_on_step(player, dtime)
  local name = player:get_player_name()
  local pli = player_info.p[name]
  player_info.do_node_checks(player)
  player_info.do_raycasts(player)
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
