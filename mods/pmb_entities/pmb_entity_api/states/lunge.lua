


pmb_entity_api.register_state({
  name = "lunge",
  change_time_min = 1,
  change_time_max = 1,
  go_to_states = {chase_player = 1},
  on_step = function(self, dtime, moveresult)
      pmb_entity_api.on_step(self, dtime, moveresult)

      pmb_entity_api.move_along_path(self, dtime, moveresult)
  end,
})
