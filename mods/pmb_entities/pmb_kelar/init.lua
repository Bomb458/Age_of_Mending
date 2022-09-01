minetest.register_entity("pmb_kelar:kelar", {
    initial_properties = {
        visual = "mesh",
        mesh = "kelar.b3d",
        textures = {"kelar.png"},
        use_texture_alpha = true,
        stepheight = 1,
        hp_max = 10,
        physical = true,
        collisionbox = {-0.3, -0.5, -0.3, 0.3, 1, 0.3},
        selectionbox = {-0.3, -0.5, -0.3, 0.3, 1, 0.3},
        pointable = true,
        -- automatic_face_movement_dir = 90.0,
        -- automatic_face_movement_max_rotation_per_sec = 360,
    },


    on_step = pmb_entity_api.get_default_movement(function(self, dtime, moveresult)
        if self._pmb_attack_time > 0 then self._pmb_attack_time = self._pmb_attack_time - dtime end

        if not pmb_entity_api.face_target_dir(self, dtime, {offset = 0}) then
            pmb_entity_api.face_movement_dir(self, dtime, {offset = 0})
        end

        pmb_entity_api.get_hostile_target(self, dtime, moveresult)

        local v = self.object:get_velocity()
        local overall_vel = math.sqrt((v.x^2) + (v.z^2))
        if self._pmb_to_pos and overall_vel > 1 then
            pmb_entity_api.set_my_animation(self, "charge", nil, {"charge"})
        else
            pmb_entity_api.set_my_animation(self, "idle", nil, {"idle"})
        end

        local p = self.object:get_pos()
        local target_pos = self._pmb_to_pos
        if self._pmb_attack_time <= 0 and target_pos and vector.distance(p, target_pos) < 5 then
            pmb_entity_api.go_to_new_state(self, "lunge")
            local dir = vector.direction(p, target_pos)
            dir.y = 0.3
            dir = vector.multiply(dir, 7)
            self.object:set_velocity(dir)
            self._pmb_attack_time = 2
        end
    end),


    on_activate = function(self)
        self.object:set_armor_groups({fleshy=70, cracky=100})
    end,
    _pmb_speed = 2,
    _pmb_acceleration = 20,
    _pmb_gravity = 9,
    _pmb_hostile = {player=1},
    _animations = {
        idle = {frames={x=0, y=39}},
        charge = {frames={x=50, y=69}},
    },
    _pmb_wander = 3,
    _pmb_range = 20,
    _pmb_state_time = 2,
    _pmb_state = pmb_entity_api.state["chase_player"],
    _pmb_attack_time = 1,
})

minetest.register_craftitem("pmb_kelar:kelar_spawn",
{
    description = "Golem spawn egg",
    on_place = function(itemstack, placer, pointed_thing)
        local ent = minetest.add_entity(vector.offset(minetest.get_pointed_thing_position(pointed_thing), 0, 1, 0), "pmb_kelar:kelar")
    end,
})
