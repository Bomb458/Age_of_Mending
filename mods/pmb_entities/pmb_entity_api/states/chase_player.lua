


pmb_entity_api.register_state({
    name = "chase_player",
    change_time_min = 9,
    change_time_max = 13,
    go_to_states = {roam = 1},
    on_step = function(self, dtime, moveresult)
        pmb_entity_api.on_step(self, dtime, moveresult)
        pmb_entity_api.get_hostile_target(self, dtime, moveresult)

        if not self._pmb_target then
            return pmb_entity_api.go_to_new_state(self)
        end

        
        local p = self.object:get_pos()
        local target_pos = nil
        if self._pmb_target then target_pos = self._pmb_target:get_pos() end
        if self._pmb_target and vector.distance(p, target_pos) < 10 then
            -- self._pmb_path = nil
            -- pmb_entity_api.get_hostile_target(self, dtime, moveresult)
        end

        pmb_entity_api.move_along_path(self, dtime, moveresult)
    end,
})
