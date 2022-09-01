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
        automatic_face_movement_max_rotation_per_sec = 180,
    },
    --[[
    on_activate = function(self, staticdata, dtime)
        local prevdata = minetest.deserialize(staticdata)
        if not prevdata then return end
        for key, data in pairs(prevdata) do
            self[key] = data
        end
        minetest.log("Did init")
        --self._animation = "idle"
        --self._animations = {
        --    idle = {x=10, y=49},
        --    charge = {x=51, y=90},
        --}
    end,
    get_staticdata = function(self)
        local test = self
        test.object = nil
        return minetest.serialize(test)
    end,]]
    on_step = pmb_entity_api.get_default_movement(function(self)
        --self.object:remove()
        --if true then return end
        if self._pmb_to_pos then
            pmb_entity_api.set_my_animation(self, "charge", nil, {"charge"})
        else
            pmb_entity_api.set_my_animation(self, "idle", nil, {"idle"})
        end
        -- self._pmb_to_pos = vector.new(0,0,0)
    end),
    on_activate = function(self)
        self.object:set_armor_groups({fleshy=70, cracky=100})
    end,
    _pmb_speed = 4,
    _pmb_gravity = 9,
    _pmb_hostile = {player=1},
    _animations = {
        idle = {frames={x=0, y=40}},
        charge = {frames={x=41, y=80}},
    },
    _pmb_wander = 3,
    _pmb_range = 20,
    _pmb_state_time = 2,
    _pmb_state = pmb_entity_api.state["chase_player"],
    _pmb_attack_time = 2,
})

minetest.register_craftitem("pmb_golem:golem_spawn",
{
    description = "Golem spawn egg",
    on_place = function(itemstack, placer, pointed_thing)
        local ent = minetest.add_entity(minetest.get_pointed_thing_position(pointed_thing), "pmb_golem:golem")
    end,
})