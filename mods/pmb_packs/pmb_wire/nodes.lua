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

function pmb_wire.activate(pos, payload)
  local reset_payload = {
    charge = payload.charge,
    signal = 0,
    message = payload.message
  }
  if minetest.registered_nodes[minetest.get_node(pos).name]._charge ~= payload.signal then
    pmb_node_update.update_node_propagate(pos, "wire", {}, pmb_wire.propagate_limit, 0, payload)
    minetest.after(0.1, pmb_node_update.update_node_propagate, pos, "wire", {}, pmb_wire.propagate_limit, 0, reset_payload)
  end
end

function pmb_wire.on_rightclick(pos, node, clicker, itemstack, pointed_thing)
  local payload = pmb_wire.get_payload()
  payload.message = "Hello from player: " .. clicker:get_player_name() .. ". This message originated from " .. tostring(pos)
  pmb_wire.activate(pointed_thing.under, payload)
end


for i=0, 1 do
  minetest.register_node('pmb_wire:wire_' .. i, {
    description = 'Wire',
    groups = { item_wire = 1, solid = 1, dig_immediate = 3, wire = 1,},
    tiles = { 'pmb_wire.png^[colorize:#ff4444:'..(i==0 and 0 or 255) },
    drop = 'pmb_wire:wire_0',
    sounds = pmb_sounds.default_stone(),
    _on_node_update = pmb_wire.on_update_wire,
    on_rightclick = pmb_wire.on_rightclick,
    _charge = i,
  })
end



-- WIRE CHAT SEND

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



-- REPEATER
local adjacent = {
  [0] = vector.new( 0,-1, 0),
  [1] = vector.new( 0, 1, 0),
  [2] = vector.new( 1, 0, 0),
  [3] = vector.new(-1, 0, 0),
  [4] = vector.new( 0, 0, 1),
  [5] = vector.new( 0, 0,-1),
}

local function get_wire_facedir_vec(pos)
  local meta = minetest.get_meta(pos)
  local vec = vector.new(meta:get_int("face_x") or 0, meta:get_int("face_y") or 0, meta:get_int("face_z") or 0)
  return vec
end
local function set_wire_facedir_vec(pos, vec)
  local meta = minetest.get_meta(pos)
  meta:set_int("face_x", vec.x)
  meta:set_int("face_y", vec.y)
  meta:set_int("face_z", vec.z)
  return vec
end

local function repeater_activate_adjacent(pos, payload)
  local facedir_pos = get_wire_facedir_vec(pos)
  if facedir_pos ~= pos then
    -- find the position it's coming from
    local from_node_pos = vector.subtract(pos, facedir_pos)
    local from_node = minetest.get_node(from_node_pos)
    --
    if minetest.registered_nodes[from_node.name]._charge == payload.signal then
      -- find the position it's facing into
      local face_node_pos = vector.add(pos, facedir_pos)
      if minetest.get_item_group(minetest.get_node(face_node_pos).name, "wire") ~= 0 then
        payload = payload or pmb_wire.get_payload()
        payload.charge = pmb_wire.propagate_limit
        -- minetest.after(0.1, pmb_node_update.update_node_propagate, face_node_pos, "wire", {}, pmb_wire.propagate_limit, 0, payload)
        minetest.after(0.2, pmb_wire.activate, face_node_pos, payload)
      end
      return true -- this means the repeater was charged
    end
  end
  return false -- this means it was not charged / not connected to a wire
end

function pmb_wire.on_update_repeater(pos, cause, user, count, payload)
  if cause ~= "wire" then return false end
  if repeater_activate_adjacent(pos, payload) then
    local node = minetest.get_node(pos)
    minetest.swap_node(pos, {name="pmb_wire:wire_repeater_" .. ((payload.signal>0 and 1) or 0), param2 = node.param2})
  end
  return false -- always stop the update, since you're starting a new one
end

for i=0, 1 do
  minetest.register_node('pmb_wire:wire_repeater_' .. i, {
    description = 'Chat sender',
    groups = { item_wire_repeater = 1, solid = 1, dig_immediate = 3, wiring = 1,},
    tiles = { 'pmb_wire_repeater.png^[colorize:#ffaa55:'..(i==0 and 0 or 100) },
    drop = 'pmb_wire:wire_repeater_0',
    sounds = pmb_sounds.default_stone(),
    _on_node_update = pmb_wire.on_update_repeater,
    _charge = i,
    paramtype2 = "facedir",
    after_place_node = function(position, placer, itemstack, pointed_thing, flags)
      pmb_util.rotate_and_place_against(position, placer, itemstack, pointed_thing, flags)
      set_wire_facedir_vec(position, vector.subtract(position, pointed_thing.under))
    end,
  })
end
