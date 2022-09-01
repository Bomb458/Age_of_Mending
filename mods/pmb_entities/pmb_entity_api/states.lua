
pmb_entity_api.state["default"] = {
  name = "default",
  change_time_min = 5,
  change_time_max = 10,
  time = 10,
  go_to_states = {"default"} or nil,
  come_from_states = {"default"} or nil,
  on_step = function(self, dtime, moveresult)
    minetest.log("WARNING: mob with no state!")
  end,
}

local function state_shallow_copy(from_state, to_state)
  local ret = {}
  for index, val in pairs(from_state) do
    if not to_state[index] then
      ret[index] = val
    else
      ret[index] = to_state[index]
    end
  end
  return ret
end


function pmb_entity_api.register_state(state)
  pmb_entity_api.state[state.name] = state_shallow_copy(pmb_entity_api.state.default, state)
end

function pmb_entity_api.do_state_timer(state, dtime)
  state.state_time = state.time + dtime
  if state.time <= 0 then
    state.time = state.time + math.random() * (state.change_time_max - state.change_time_min) + state.change_time_min
    return true
  end
  return false
end
