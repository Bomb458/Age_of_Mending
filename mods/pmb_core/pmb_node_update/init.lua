

-- this is intended to form a node update system, where if a node is updated by being dug, it notifies its neighbours in case they need to do something in response.

pmb_node_update = {}


pmb_node_update.update_functions = {}


local calls = 0
local call_limit = 200 -- per step

local function reset_calls(dtime)
  -- if calls ~= 0 then
  --   minetest.log(calls)
  -- end
  calls = 0
end

minetest.register_globalstep(reset_calls)

function pmb_node_update.register_on_node_update(name, func)
  local uf = pmb_node_update.update_functions
  uf[name] = func
end

local adjacent = {
  [0] = vector.new(0, 1, 0),
  [1] = vector.new(0, -1, 0),
  [2] = vector.new(1, 0, 0),
  [3] = vector.new(-1, 0, 0),
  [4] = vector.new(0, 0, 1),
  [5] = vector.new(0, 0, -1),
}

function pmb_node_update.update_node_propogate(pos, cause, user, count)
  -- only allow a certain limit on total updates per server step
  calls = calls + 1
  if calls > call_limit then
    minetest.log("WARNING! TOO MANY NODE UPDATES ARE HAPPENING.")
    return false end

  -- only allow 15 recursions per update
  if count > 15 then return end

  local offset = 2 -- math.random(0, 5)
  for i=0, #adjacent do
    local p = adjacent[(i + offset) % 6]
    local v = vector.add(pos, p)
    if count == 0 then
      pmb_node_update.update_node(v, cause, user, count+1)
    else
      minetest.after(0.005, pmb_node_update.update_node, v, cause, user, count+1)
    end
  end
end

function pmb_node_update.update_node(pos, cause, user, count)
  if count > 16 then return false end
  -- minetest.log(tostring(pos) .. " was tested for update, "..count)

  local updated = false
  local node = minetest.registered_nodes[(minetest.get_node(pos).name)]

  if node then
    if node._on_node_update and node._on_node_update(pos, cause, user, count+1) then
      updated = true
    end
    -- go through the registered update funcs and if any of them return true, propogate the update
    local uf = pmb_node_update.update_functions
    for key, value in pairs(uf) do
      if value(pos, cause, user, count) then
        updated = true
      end
    end
  end

  if updated then
    pmb_node_update.update_node_propogate(pos, cause, user, count+1)
    return true
  end
end



minetest.register_on_dignode(
  function(pos, oldnode, digger)
    pmb_node_update.update_node_propogate(pos, "dig", digger, 0)
  end
)
minetest.register_on_placenode(
  function(pos, oldnode, digger)
    pmb_node_update.update_node_propogate(pos, "place", digger, 0)
  end
)
minetest.register_on_punchnode(
  function(pos, node, puncher, pointed_thing)
    pmb_node_update.update_node(pos, "punch", puncher, 0)
  end
)


