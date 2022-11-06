local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)

local coral_bug = {}
function coral_bug.do_sound(self, name, gain)
    minetest.sound_play(("pmb_underworld_"..name), {
        gain = gain or 1,
        pos = self.object:get_pos(),
        object = self.object,
        pitch = (math.random()*0.2) + 0.9
    })
end

minetest.register_entity("pmb_underworld:coral_bug", {
    initial_properties = {
        visual = "mesh",
        mesh = "pmb_underworld_coral_bug.b3d",
        textures = {"pmb_underworld_coral_bug.png"},
        use_texture_alpha = true,
        stepheight = 0.2,
        hp_max = 2,
        physical = true,
        collisionbox = {-3/16, -0.5, -3/16,  3/16,  3/16,  6/16,  3/16},
        selectionbox = {-3/16, -0.5, -3/16,  3/16,  3/16,  6/16,  3/16},
        pointable = true,
        damage_texture_modifier = "^[colorize:#ff9999:50",
        -- automatic_face_movement_dir = 90.0,
        -- automatic_face_movement_max_rotation_per_sec = 360,
    },
    glow = 8,


    on_step = pmb_entity_api.do_states(),
    -- _drop = {
    --     max_items = 2,
    --     items = {
    --         {
    --             rarity = 4,
    --             items = {"pmb_items:copper_nugget"},
    --         },
    --     }
    -- },
    on_death = function(self, killer)
        if killer then
            pmb_entity_api.do_drops(self)
            coral_bug.do_sound(self, "soul_escape", 0.2)
            local pos = self.object:get_pos()
            local va = 0.2
            for i = 1, 10 do
                minetest.add_particle({
                    pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
                    velocity = vector.new(0,math.random(),0),
                    expirationtime = math.random() * 4,
                    size = math.random() * 4,
                    collisiondetection = false,
                    vertical = false,
                    texture = "pmb_underworld_lava_coral_particle.png",
                    glow = 4,
                })
            end
        end
    end,

    _states = {
        idle = {
            animation = "idle",
            step = function(self, dtime, moveresult)
                if not self._pmb_idle_time then self._pmb_idle_time = 0
                else self._pmb_idle_time = self._pmb_idle_time + dtime end
                pmb_entity_api.get_target(self)
                -- if (self._pmb_target and pmb_entity_api.get_target_dist(self) > 2) then return "walk" end
                pmb_entity_api.get_wander(self, 30)
                pmb_entity_api.decelerate(self, 0.90)
                local dist = pmb_entity_api.get_target_dist(self)
                if (self._pmb_to_pos and self._pmb_idle_time > 1) then
                    if  ((not self._pmb_target) or (dist and dist > 2)) then
                        self._pmb_idle_time = nil
                        return "walk"
                    end
                end
            end,
        },
        walk = {
            animation = "walk",
            step = function(self, dtime, moveresult)
                if self._pmb_target and not self._pmb_to_pos then
                    self._pmb_to_pos = self._pmb_target:get_pos()
                    self._pmb_path = {self._pmb_to_pos}
                end
                pmb_entity_api.get_path(self, pmb_entity_api.min_cost)
                pmb_entity_api.do_path(self)
                pmb_entity_api.check_jump(self, 5)
                pmb_entity_api.decelerate(self, 0.90)
                if self._pmb_path then
                    pmb_entity_api.rotate_to_path(self, dtime*3)
                end
                if (not self._pmb_to_pos) then return "idle" end
                local dist = pmb_entity_api.get_target_dist(self)
                if (self._pmb_target and (dist and dist < 2)) then return "idle" end
            end,
        },
    },
    _default_state = "idle",
    on_activate = function(self)
        self.object:set_armor_groups({fleshy=70})
    end,
    on_punch = function(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
        if damage and damage > 0 then
            -- coral_bug.do_sound(self, "hurt_0", 1)
        end
        return pmb_entity_api.damage.on_punch(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
    end,
    _pmb_speed = 5,
    _pmb_acceleration = 20,
    _pmb_gravity = 9,
    _pmb_hostile = {player=1},
    _animations = {
        idle = {frames={x=0, y=40}},
        walk = {frames={x=50, y=70}},
        dive = {frames={x=80, y=120}}
    },
    _pmb_wander = 3,
    _pmb_range = 20,
})
minetest.register_craftitem("pmb_underworld:lava_coral_bulb", {
	description = S("Lava Coral Bulb"),
	inventory_image = "pmb_underworld_lava_coral_bulb.png",
	groups = { item_lava_coral_bulb = 1, craftitem = 1, lava_coral = 1, },
    on_place = function(itemstack, placer, pointed_thing)
        local node = minetest.get_node(pointed_thing.under)
        if minetest.get_item_group(node.name, "lava_coral") > 0 then
            local ent = minetest.add_entity(vector.offset(minetest.get_pointed_thing_position(pointed_thing), 0, 1, 0), "pmb_underworld:coral_bug")
            itemstack:take_item()
        end
        return itemstack
    end,
})

local allowed_biomes = {underworld_coral = 1}

if pmb_mob_spawn then
    pmb_mob_spawn.register_mob({
        name = "pmb_underworld:coral_bug",
        groups = {"passive", "pmb_underworld_coral_bug"},
        biomes = {},
        on_spawn = function(self, pos) end,
        can_spawn = function(pos)
            if not pmb_dimensions.is_in("underworld", pos) then return false end
            local bdata = minetest.get_biome_data(pos)
            if not allowed_biomes[bdata] then return false end
            if pmb_mob_spawn.has_light(pos, 10, 15) then
                if pmb_entity_api.has_mobs_in_radius(pos, 40, {"pmb_underworld:coral_bug"}, 0, 3) then
                    return true
                end
            end
            return false
        end,
        can_despawn = function(self)
            if self._age and self._age < 20 then return false end
            return true
        end,
    })
    pmb_mob_spawn.cap.pmb_underworld_coral_bug.max = 30
end



