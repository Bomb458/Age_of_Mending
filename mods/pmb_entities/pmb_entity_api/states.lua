
pmb_entity_api.state["default"] = {
  name = "default",
  change_time_min = 5,
  change_time_max = 10,
  go_to_states = {default = 1},
  only_come_from = nil,
  on_step = function(self, dtime, moveresult)
    pmb_entity_api.on_step(self, dtime, moveresult)
    return nil
  end,
  on_state_start = function(self, dtime, moveresult)
    return nil
  end,
  on_state_end = function(self, dtime, moveresult)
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

function pmb_entity_api.on_state_start(self)
  if self._pmb_state and self._pmb_state.on_state_start then
    self._pmb_state.on_state_start(self)
  end
end

function pmb_entity_api.on_state_end(self)
  if self._pmb_state and self._pmb_state.on_state_end then
    self._pmb_state.on_state_end(self)
  end
end

function pmb_entity_api.register_state(state)
  pmb_entity_api.state[state.name] = state_shallow_copy(pmb_entity_api.state.default, state)
end

function pmb_entity_api.get_state(self)
  if self._pmb_state then return self._pmb_state.name
  else return ""
  end
end

function pmb_entity_api.set_state(self, state_name)
  minetest.log("STATE SET TO "..state_name.." FROM "..self._pmb_state.name)
  pmb_entity_api.on_state_end(self)
  self._pmb_state = pmb_entity_api.state[state_name]
  pmb_entity_api.on_state_start(self)
  self._pmb_state_time = ((math.random() * (self._pmb_state.change_time_max
  - self._pmb_state.change_time_min)) + self._pmb_state.change_time_min)
end

-- gets a new state based on your previous one, or if "state" is defined, override it with that state
function pmb_entity_api.go_to_new_state(self, state_name)
  if not self._pmb_state_time then self._pmb_state_time = 1 end
  if not self._pmb_state then self._pmb_state = pmb_entity_api.state.default end
  local newstate = false

  if state_name and ((not self._pmb_state) or self._pmb_state.name ~= state_name) then
    newstate = state_name
  elseif not state_name then
    newstate = pmb_entity_api.get_new_state(self._pmb_state).name
  end

  if self._pmb_state.only_come_from and not self._pmb_state.only_come_from[newstate] then
    return false
  elseif newstate then
    pmb_entity_api.set_state(self, newstate)
  end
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
      return pmb_entity_api.state[key]
    end
  end
  return pmb_entity_api.state["default"]
end

function pmb_entity_api.do_state_timer(self, dtime)
  if self._pmb_state_time == nil then self._pmb_state_time = 1 end
  self._pmb_state_time = self._pmb_state_time - dtime
  if self._pmb_state_time <= 0 then
    return pmb_entity_api.go_to_new_state(self)
  end
  return false
end
