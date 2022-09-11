


minetest.register_entity("pmb_elementals:stone", {
    initial_properties = {
        visual = "mesh",
        mesh = "pmb_elemental.b3d",
        textures = {"stonetex32.png"},
        use_texture_alpha = true,
        stepheight = 1,
        hp_max = 10,
        physical = true,
        collisionbox = {-0.3, -0.5, -0.3, 0.3, 2.1, 0.3},
        selectionbox = {-0.3, -0.5, -0.3, 0.3, 2.1, 0.3},
        pointable = true,
        -- automatic_face_movement_dir = 90.0,
        -- automatic_face_movement_max_rotation_per_sec = 360,
    },


    on_step = pmb_entity_api.do_states(),

    _states = {
        idle = {
            animation = "idle",
            step = function(self, dtime, moveresult)
                if not self._pmb_idle_time then self._pmb_idle_time = 0
                else self._pmb_idle_time = self._pmb_idle_time + dtime end
                pmb_entity_api.get_target(self)
                if self._pmb_to_pos and self._pmb_idle_time > 1 then
                    self._pmb_idle_time = nil
                    return "charge"
                end
            end,
        },
        charge = {
            animation = "charge",
            step = function(self, dtime, moveresult)
                if not self._pmb_attack_cooldown then self._pmb_attack_cooldown = 4 end
                if self._pmb_attack_cooldown > 0 then self._pmb_attack_cooldown = self._pmb_attack_cooldown - dtime end

                if self._pmb_target and not self._pmb_to_pos then
                    self._pmb_to_pos = self._pmb_target:get_pos()
                    self._pmb_path = {self._pmb_to_pos}
                end
                pmb_entity_api.get_target(self)
                pmb_entity_api.get_path(self, pmb_entity_api.min_cost)
                pmb_entity_api.do_path(self)
                if self._pmb_path and #self._pmb_path > 2 then
                    pmb_entity_api.rotate_to_path(self, dtime*3)
                else
                    pmb_entity_api.rotate_to_target(self, dtime*3)
                end
                if (not self._pmb_to_pos) and (not self._pmb_target) then return "idle" end

                if self._pmb_to_pos and self._pmb_attack_cooldown <= 0 and pmb_entity_api.min_cost(self._pmb_to_pos, self.object:get_pos()) < 4 then
                    pmb_entity_api.do_path(self, 0)
                    self._pmb_attack_cooldown = nil
                    return "smash"
                end
            end,
        },
        smash = {
            animation = "smash",
            step = function(self, dtime, moveresult)
                if not self._pmb_target then
                    pmb_entity_api.get_target(self)
                end
                if not self._pmb_path then
                    pmb_entity_api.get_path(self, pmb_entity_api.min_cost)
                end
                pmb_entity_api.rotate_to_target(self, dtime*2)
                if not self._pmb_smash_time then self._pmb_smash_time = 2.4 end
                if self._pmb_smash_time > 0 then self._pmb_smash_time = self._pmb_smash_time - dtime end

                if self._pmb_smash_time <= 0 then
                    self._pmb_smash_time = nil
                    return "charge"
                end
            end,
        },
    },
    --_default_state = "idle",
    on_activate = function(self)
        self.object:set_armor_groups({fleshy=70, cracky=100})
    end,
    on_punch = function(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
        -- self._state = "smash"
    end,
    _pmb_speed = 0.7,
    _pmb_acceleration = 10,
    _pmb_gravity = 6,
    _pmb_hostile = {player=1},
    _animations = {
        idle = {frames={x=0, y=49}},
        charge = {frames={x=60, y=119}},
        smash = {frames={x=130, y=189}, loop = false},
    },
    _pmb_wander = 3,
    _pmb_range = 20,
})

minetest.register_craftitem("pmb_elementals:stone_spawn",
{
    description = "Stone Elemental Spawner",
    on_place = function(itemstack, placer, pointed_thing)
        local ent = minetest.add_entity(vector.offset(minetest.get_pointed_thing_position(pointed_thing), 0, 1, 0), "pmb_elementals:stone")
    end,
})
