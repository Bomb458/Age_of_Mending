

pmb_entity_api.register_state({
    name = "roam",
    change_time_min = 1,
    change_time_max = 3,
    go_to_states = {roam = 1} or nil,
    on_step = function(self, dtime, moveresult)
        pmb_entity_api.on_step(self, dtime, moveresult)

        if pmb_entity_api.get_hostile_target(self, dtime, moveresult) then
            -- pmb_entity_api.go_to_new_state(self, "chase_player")
        end

        pmb_entity_api.get_roam_target(self, dtime, moveresult)

        pmb_entity_api.move_along_path(self, dtime, moveresult)
    end,
})
