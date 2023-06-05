local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)



function pmb_animals.do_sound(self, name, gain)
    minetest.sound_play(("pmb_animals_"..name), {
        gain = gain or 1,
        pos = self.object:get_pos(),
        object = self.object,
        pitch = (math.random()*0.2) + 0.9
    })
end

local wolf = {
    initial_properties = {
        visual = "mesh",
        mesh = "wolf.b3d",
        textures = {"wolf.png"},
        use_texture_alpha = false,
        stepheight = 0.5,
        hp_max = 20,
        physical = true,
        collisionbox = {-0.3, -0.5, -0.3, 0.3, 0.5, 0.3},
        selectionbox = {-0.3, -0.5, -0.3, 0.3, 0.5, 0.3},
        pointable = true,
        damage_texture_modifier = "^[colorize:#ff9999:50",
    },
    _name = "pmb_animals:wolf",

    on_step = pmb_entity_api.do_states(),
    _drop = {
        max_items = 2,
        items = {
            {
                rarity = 4,
                items = {"pmb_stone:cobble"},
            },
        }
    },
    -- on_death = function(self, killer)
    --     if killer then
    --         pmb_entity_api.do_drops(self)
    --         for i=1, 10 do
    --             minetest.add_particle({
    --                 pos = self.object:get_pos(),
    --                 velocity = vector.new((math.random()-0.5)*3, (math.random())*2, (math.random()-0.5)*3),
    --                 expirationtime = math.random(),
    --                 size = math.random() * 2 + 2,
    --                 collisiondetection = false,
    --                 vertical = false,
    --                 texture = "wolf_particle.png",
    --             })
    --         end
    --     end
    -- end,

    _states = {
        on_step = function(self, dtime, moveresult)
            pmb_entity_api.test_fall_damage(self, dtime, false)
            if not self.object:get_pos() then
                return "die"
            end
            if self._pmb_target then
                self._pmb_speed = 7
            else
                self._pmb_speed = 2
            end
        end,
        idle = {
            animation = "idle",
            on_state_start = function(self)
            end,
            step = function(self, dtime, moveresult)
                if not self._pmb_idle_time then self._pmb_idle_time = 0
                else self._pmb_idle_time = self._pmb_idle_time + dtime end
                pmb_entity_api.get_target(self)
                pmb_entity_api.get_wander(self, 300)
                if self._pmb_to_pos and self._pmb_idle_time > 1 then
                    self._pmb_idle_time = nil
                    if self._pmb_target then
                        return "charge"
                    else
                        return "roam"
                    end
                end
            end,
        },
        roam = {
            animation = "walk",
            on_state_start = function(self)
            end,
            step = function(self, dtime, moveresult)
                if not self._pmb_attack_cooldown then self._pmb_attack_cooldown = 2 end
                if self._pmb_attack_cooldown > 0 then self._pmb_attack_cooldown = self._pmb_attack_cooldown - dtime end

                pmb_entity_api.get_and_follow_target(self)
                pmb_entity_api.check_jump(self, 5)

                -- no target or target pos
                if (not self._pmb_to_pos) and (not self._pmb_target) then
                    return "idle"
                end

                -- found target, so chase them
                if self._pmb_target then
                    return "charge"
                end

                local dist = pmb_entity_api.get_target_dist(self)

                pmb_entity_api.rotate_to_path(self, dtime*8)
            end,
        },
        charge = {
            animation = nil,
            on_state_start = function(self)
            end,
            step = function(self, dtime, moveresult)
                if not self._pmb_attack_cooldown then self._pmb_attack_cooldown = 2 end
                if self._pmb_attack_cooldown > 0 then self._pmb_attack_cooldown = self._pmb_attack_cooldown - dtime end

                local tmp_vel = self.object:get_velocity()
                tmp_vel.y = 0
                if vector.length(tmp_vel) > 4 then
                    pmb_entity_api.set_my_animation(self, "run")
                elseif vector.length(tmp_vel) > 1 then
                    pmb_entity_api.set_my_animation(self, "walk")
                else
                    pmb_entity_api.set_my_animation(self, "idle")
                end

                pmb_entity_api.get_and_follow_target(self)
                pmb_entity_api.check_jump(self, 5)

                -- no target or target pos
                if (not self._pmb_to_pos) and (not self._pmb_target) then
                    return "idle"
                end

                -- no target, so roam
                if not self._pmb_target then
                    return "roam"
                end

                local dist = pmb_entity_api.get_target_dist(self)

                if false and dist and dist < 5 then
                    pmb_entity_api.rotate_to_target(self, dtime*2)
                end
                pmb_entity_api.rotate_to_path(self, dtime*8)

                pmb_entity_api.punch_in_radius(self, 1, 3, {
                    damage_groups = { fleshy = 2 }
                })

                if (dist and dist > 50) or self._pmb_state_time > 1 then
                    pmb_entity_api.get_target(self)
                end

                if self._pmb_to_pos and self._pmb_attack_cooldown <= 0 and dist and dist < 6 then
                    -- pmb_entity_api.do_path(self, 0)
                    self._pmb_attack_cooldown = nil
                    local vel = self.object:get_velocity()
                    vel.x = 0
                    vel.z = 0
                    self.object:set_velocity(vel)
                    return "pre_lunge"
                end
            end,
        },
        pre_lunge = {
            animation = "idle",
            on_state_start = function(self)
                self._pmb_lunge_time = 0.01
            end,
            step = function(self, dtime, moveresult)
                if not self._pmb_target then
                    pmb_entity_api.get_target(self)
                end
                if not self._pmb_path then
                    pmb_entity_api.get_path(self, pmb_entity_api.min_cost)
                end
                pmb_entity_api.rotate_to_target(self, dtime*3)

                if not self._pmb_lunge_time then self._pmb_lunge_time = 0.01 end
                if self._pmb_lunge_time > 0 then self._pmb_lunge_time = self._pmb_lunge_time - dtime end

                if self._pmb_lunge_time <= 0 then
                    self._pmb_lunge_time = nil
                    return "lunge"
                end
            end,
        },
        lunge = {
            animation = "lunge",
            on_state_start = function(self)
                pmb_animals.do_sound(self, "lunge_"..(math.random(0,3)), 1)
                self._pmb_path = nil
                self._pmb_to_pos = nil
            end,
            step = function(self, dtime, moveresult)
                if not self._pmb_attack_time then self._pmb_attack_time = 1
                else self._pmb_attack_time = self._pmb_attack_time - dtime end

                if self._pmb_attack_time == 1 then
                    if not self._pmb_target then
                        return "idle"
                    end
                    local target_pos = self._pmb_target:get_pos()
                    local pos = self.object:get_pos()
                    local dir = vector.direction(pos, target_pos)
                    local yaw = minetest.dir_to_yaw(dir)
                    self.object:set_yaw(yaw)
                    dir = vector.multiply(dir, self._pmb_speed * 1.2)
                    dir.y = 3
                    self.object:set_velocity(dir)
                end

                if self._pmb_attack_time <= 0 then
                    self._pmb_attack_time = nil
                    return "charge"
                end

                local dist = pmb_entity_api.get_target_dist(self)
                if self._pmb_since_attack >= 1 and dist and dist < 2 then
                    self._pmb_target:punch(self.object, 1.0, {
                        full_punch_interval = 1.0,
                        damage_groups = { fleshy = 2, blunt = 0 }
                    }, nil)
                    self._pmb_since_attack = 0
                end
            end,
        },
    },
    _default_state = "idle",
    on_activate = function(self, staticdata, dtime_s)
        self.object:set_armor_groups({fleshy=200, cracky=100, projectile=200, magic=100, blunt=100, sharp=200})
        self.object:set_hp(self._pmb_max_health)
        pmb_entity_api.on_activate(self, staticdata, dtime_s)
    end,
    get_staticdata = function(self)
        pmb_entity_api.get_staticdata(self)
    end,
    on_deactivate = function(self, removal)
        pmb_entity_api.on_deactivate(self, removal)
    end,
    on_punch = function(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
        if damage and damage > 0 then
            pmb_animals.do_sound(self, "hurt_0", 1)
            if puncher and puncher ~= self.object and not self._pmb_target then
                self._pmb_target = puncher
                pmb_entity_api.set_state(self, "charge")
            end
        end
        return pmb_entity_api.damage.on_punch(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
    end,
    _pmb_staticdata_load_list = {
        "_pmb_speed",
        "_pmb_damage_groups",
        "_pmb_hostile",
    },
    _pmb_speed = 2,
    _pmb_acceleration = 20,
    _pmb_gravity = 9,
    _pmb_max_health = 20,
    _pmb_hostile = {player=1},
    _pmb_damage_groups = { fleshy = 2, blunt = 0 },
    _animations = {
        idle = {frames={x=0, y=9}},
        walk = {frames={x=10, y=29}},
        run = {frames={x=40, y=54}},
        lunge = {frames={x=40, y=54}},
    },
    _pmb_wander = 3,
    _pmb_range = 20,
}


minetest.register_entity("pmb_animals:wolf", wolf)


minetest.register_craftitem("pmb_animals:wolf_spawn",
{
    description = "Wolf spawn egg",
    inventory_image = "wolf.png",
    on_place = function(itemstack, placer, pointed_thing)
        local ent = minetest.add_entity(vector.offset(minetest.get_pointed_thing_position(pointed_thing), 0, 1, 0), "pmb_animals:wolf")
    end,
})


local _biomes = { ["taiga_tall"]=1, ["taiga_tall_dense"]=1, ["ruined_valley"]=1, ["ash_forest_dense"]=1 }

if pmb_mob_spawn then
    pmb_mob_spawn.register_mob({
        name = "pmb_animals:wolf",
        groups = {"hostile", "nature", "pmb_animals_wolf"},
        biomes = {},
        on_spawn = function(self, pos)
            for i = 0, (math.random(0,3)) do
                local spos = vector.offset(
                    pos,
                    math.random()*2-1,
                    0.8,
                    math.random()*2-1
                )
                minetest.add_entity(spos, "pmb_animals:wolf")
            end
        end,
        can_spawn = function(pos, spawn_info)
            if math.random() > 0.1 then return false end
            if not pmb_dimensions.is_in("overworld", pos) then return false end
            if not pmb_mob_spawn.has_head_room(pos, 2) then return false end
            local node_below = minetest.get_node(vector.offset(
                pos, 0, -1, 0
            ))
            if minetest.get_item_group(node_below.name, "forest") == 0
            and _biomes[spawn_info.biome_name] == nil then
                return false
            end

            if pmb_mob_spawn.has_natural_light(pos, 9, 15) then
                if pmb_entity_api.has_mobs_in_radius(pos, 100, {"pmb_animals:wolf"}, 0, 0) then
                    -- minetest.chat_send_all("spawned wolf")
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
    pmb_mob_spawn.cap.pmb_animals_wolf.max = 20
    pmb_mob_spawn.cap.nature.max = 40
end
