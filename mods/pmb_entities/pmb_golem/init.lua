minetest.register_entity("pmb_golem:golem", {
    initial_properties = {
        visual = "mesh",
        mesh = "golem.b3d",
        textures = {"golem.png"},
        use_texture_alpha = true,
        stepheight = 1,
        hp_max = 10,
        physical = true,
        automatic_face_movement_dir = -90.0,
        automatic_face_movement_max_rotation_per_sec = 270.0,
    },
    on_step = pmb_entity_api.do_states(),
    on_activate = function(self)
        self.object:set_armor_groups({fleshy=70, cracky=100})
    end,
    _pmb_speed = 4,
    _pmb_hostile = {player=1},
    _animations = {
        idle = {frames={x=0, y=40}},
        charge = {frames={x=41, y=80}},
    },
    _states = {
        idle = {
            animation = "idle",
            step = function(self, dtime, moveresult)
                pmb_entity_api.get_target(self)
                if self._pmb_to_pos and not self._pmb_path then
                    pmb_entity_api.get_path(self, pmb_entity_api.min_cost)
                end
                if self._pmb_path and #self._pmb_path > 2 then
                    return "charge"
                end
            end,
        },
        charge = {
            animation = "charge",
            step = function(self, dtime, moveresult)
                --minetest.log("a"..tostring(not self._pmb_to_pos)..tostring(not self._pmb_path))
                pmb_entity_api.do_path(self)
                --minetest.log(tostring(not self._pmb_to_pos)..tostring(not self._pmb_path))
                if not self._pmb_to_pos then
                    return "idle"
                end
            end,
        },
    },
    _default_state = "idle",
})

minetest.register_craftitem("pmb_golem:golem_spawn",
{
    description = "Golem spawn egg",
    on_place = function(itemstack, placer, pointed_thing)
        local ent = minetest.add_entity(minetest.get_pointed_thing_position(pointed_thing), "pmb_golem:golem")
    end,
})