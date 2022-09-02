



pmb_entity_api.register_state({
    name = "pre_lunge",
    change_time_min = 2,
    change_time_max = 2,
    go_to_states = {lunge = 1},
    only_come_from = {chase_player = 1, roam = 1},
    on_step = function(self, dtime, moveresult)
        pmb_entity_api.on_step(self, dtime, moveresult)

        if not pmb_entity_api.face_target_dir(self, dtime, {offset = 3.14}) then
        end
    end,
    on_state_start = function(self)
        local v = self.object:get_velocity()
        v.x = 0
        v.z = 0
        self.object:set_velocity(v)
    end,
    on_state_end = function(self)
    end,
})


pmb_entity_api.register_state({
    name = "lunge",
    change_time_min = 2,
    change_time_max = 5,
    go_to_states = {chase_player = 1},
    only_come_from = {pre_lunge = 1},
    on_step = function(self, dtime, moveresult)
        pmb_entity_api.on_step(self, dtime, moveresult)

        pmb_entity_api.move_along_path(self, dtime, moveresult)
        -- minetest.log("step")
        
    end,
    on_state_start = function(self)
        if true or self._pmb_attack_time <= 0 then
            local p = self.object:get_pos()
            local target_pos = self._pmb_to_pos

            if not target_pos then
                pmb_entity_api.go_to_new_state(self)
                return
            end

            local dir = vector.direction(p, target_pos)
            dir.y = 0.3
            dir = vector.multiply(dir, 7)
            self.object:set_velocity(dir)
            self._pmb_attack_time = 2
        end
    end,
    on_state_end = function(self)
    end,
})
