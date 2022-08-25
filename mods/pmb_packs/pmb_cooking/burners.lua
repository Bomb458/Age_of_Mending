

function pmb_cooking.activate_burner(pos, node, clicker, itemstack, pointed_thing)
  local wielditem = clicker:get_wielded_item():get_name()

  if (minetest.get_item_group(wielditem, "wood") ~= 0
  or minetest.get_item_group(wielditem, "fuel") ~= 0) then
    if node.name == "pmb_cooking:fire_pit" then
      pmb_cooking.stop_node_sound(pos)
      pmb_cooking.do_node_sound(pos, node)
      node.name = node.name.."_active"
      minetest.set_node(pos, node)
      pmb_node_update.update_node_propogate(pos, "interaction", clicker, 13)
    end

    local t = minetest.get_node_timer(pos)
    local fuel_time = minetest.get_item_group(wielditem, "fuel")
    if fuel_time == 0 then fuel_time = 5 end
    fuel_time = fuel_time + (t:get_timeout() - t:get_elapsed())

    t:stop()
    t:start(fuel_time)

    itemstack:take_item()
  elseif wielditem == "" and node.name == "pmb_cooking:fire_pit_active" then
    pmb_cooking.deactivate_burner(pos, node)
  end
end

function pmb_cooking.deactivate_burner(pos, node)
  node.name = string.gsub(node.name, "_active", "")
  minetest.set_node(pos, node)
  pmb_cooking.stop_node_sound(pos)
  return false
end