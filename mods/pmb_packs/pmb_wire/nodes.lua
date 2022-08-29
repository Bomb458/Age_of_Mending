local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)


pmb_wire.max_length = 5
pmb_wire.propagate_limit = 1000

function pmb_wire.get_payload()
  return {
    charge = pmb_wire.propagate_limit,
    signal = 1,
    message = "",
  }
end


function pmb_wire.set_charge_at(pos, payload)
  -- local charge = payload.charge
  local signal = payload.signal
  minetest.set_node(pos, {name="pmb_wire:wire_"..signal})
end

function pmb_wire.turn_off(pos)
  local node = minetest.get_node(pos)
  if minetest.get_item_group(node.name, "wire") ~= 0 then
    minetest.set_node(pos, {name="pmb_wire:wire_0"})
  end
end

function pmb_wire.on_update_wire(pos, cause, user, count, payload)
  if cause ~= "wire" then return false end

  if payload.charge == 0 then
    return false
  end

  local node = minetest.get_node(pos)
  local node_def = minetest.registered_nodes[node.name]
  if node_def and (payload.signal == node_def._charge) then return false end
  pmb_wire.set_charge_at(pos, payload)
  -- minetest.after(0.1, pmb_wire.turn_off, pos)
  payload = {
    charge = payload.charge - 1,
    signal = payload.signal,
    message = payload.message
  }
  return payload
end


function pmb_wire.activate(pos, node, clicker, itemstack, pointed_thing)
  local payload = pmb_wire.get_payload()
  payload.message = "Hello from player: " .. clicker:get_player_name() .. ". This message originated from " .. tostring(pos)
  pmb_node_update.update_node_propagate(pointed_thing.under, "wire", {}, -pmb_wire.propagate_limit, 0, payload)
  local reset_payload = {
    charge = payload.charge,
    signal = 0,
    message = payload.message
  }
  minetest.after(0.1, pmb_node_update.update_node_propagate, pointed_thing.under, "wire", {}, -pmb_wire.propagate_limit, 0, reset_payload)
end


for i=0, 1 do
  minetest.register_node('pmb_wire:wire_' .. i, {
    description = 'Wire',
    groups = { item_wire = 1, solid = 1, dig_immediate = 3, wire = 1,},
    tiles = { 'pmb_wire.png^[colorize:#ff4444:'..(i==0 and 0 or 255) },
    drop = 'pmb_wire:wire_0',
    sounds = pmb_sounds.default_stone(),
    _on_node_update = pmb_wire.on_update_wire,
    on_rightclick = pmb_wire.activate,
    _charge = i,
  })
end




function pmb_wire.on_update_chat_send(pos, cause, user, count, payload)
  if cause ~= "wire" then return false end
  if payload.signal > 0 then
    minetest.log("Message: \n" .. payload.message .. "\nWas sent at " .. tostring(pos) .. " with signal strength " .. payload.charge)
  end
  minetest.swap_node(pos, {name="pmb_wire:wire_chat_send_" .. ((payload.signal>0 and 1) or 0)})
end

for i=0, 1 do
  minetest.register_node('pmb_wire:wire_chat_send_' .. i, {
    description = 'Chat sender',
    groups = { item_wire_chat_send = 1, solid = 1, dig_immediate = 3, wiring = 1,},
    tiles = { 'pmb_wire_chat_send.png^[colorize:#ffaa99:'..((i+1)/pmb_wire.max_length)*200 },
    drop = 'pmb_wire:wire_chat_send_0',
    sounds = pmb_sounds.default_stone(),
    _on_node_update = pmb_wire.on_update_chat_send,
    _charge = i,
  })
end
