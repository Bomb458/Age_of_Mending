
pmb_entity_api.state["default"] = {
  name = "default",
  change_time_min = 5,
  change_time_max = 10,
  time = 10,
  go_to_states = {default = 1} or nil,
  on_step = function(self, dtime, moveresult)
    return nil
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

-- gets a new state based on your previous one, or if "state" is defined, override it with that state
function pmb_entity_api.go_to_new_state(self, state_name)
  if state_name then
    self._pmb_state = pmb_entity_api.state[state_name]
  elseif self._pmb_state then
    self._pmb_state = pmb_entity_api.get_new_state(self._pmb_state)
  end
  self._pmb_state = pmb_entity_api.get_new_state(pmb_entity_api.state.default)
end

-- figure out from the state you already have, which state you should go to
function pmb_entity_api.get_new_state(cur_state)
  if not cur_state then return end
  local chosen_val = 0
  local total_val = 0
  for key, value in pairs(cur_state.go_to_states) do
    total_val = total_val + value
  end
  chosen_val = math.random() * total_val
  total_val = 0
  for key, value in pairs(cur_state.go_to_states) do
    total_val = total_val + value
    if total_val >= chosen_val then
      return key
    end
  end
  return "default"
end

function pmb_entity_api.do_state_timer(state, dtime)
  state.state_time = state.time - dtime
  if state.time <= 0 then
    state.time = state.time + math.random() * (state.change_time_max - state.change_time_min) + state.change_time_min
    return true
  end
  return false
end
