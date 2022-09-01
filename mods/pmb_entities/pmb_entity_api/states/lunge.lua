


pmb_entity_api.register_state({
  name = "lunge",
  change_time_min = 0.2,
  change_time_max = 0.2,
  go_to_states = {chase_player = 1},
  on_step = function(self, dtime, moveresult)
      pmb_entity_api.on_step(self, dtime, moveresult)
      local vel = self.object:get_velocity()
      local v = vector.multiply(vel, 0.98)
      v.y = vel.y
      self.object:set_velocity(v)
  end,
})
