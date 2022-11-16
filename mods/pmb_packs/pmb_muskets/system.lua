

function pmb_muskets.do_particles(pos, n)
    local va = 0.2
    local vv = 3
    local vl = 5
    n = n or 10
    for i = 1, n do
        minetest.add_particle({
            pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
            velocity = vector.new(((math.random()-0.5)*vl)^vv,((math.random()-0.5)*vl)^vv,((math.random()-0.5)*vl)^vv),
            expirationtime = (math.random()*0.1)+0.0,
            size = math.random() * 3,
            collisiondetection = false,
            vertical = false,
            texture = "pmb_muskets_smoke.png^[colorize:#ffff99:255",
            glow = 14,
        })
    end
end
function pmb_muskets.do_smoke_particles(p, n, dir, size, dist)
    local va = (size or 9) / 10
    local vv = (size or 9) / 15
    -- error("\n".."p value is "..dump(p).."\n".."dir value is "..dump(dir))
    for i = 1, n do
        local pos = vector.add(p, vector.multiply(dir, i*(dist or 0.2)))
        minetest.add_particle({
            pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
            velocity = vector.new((math.random()-0.5)*vv,(math.random()-0.5)*vv,(math.random()-0.5)*vv),
            expirationtime = math.random() * 2,
            size = math.random() * (size or 9),
            collisiondetection = false,
            vertical = false,
            texture = "pmb_muskets_smoke.png^[opacity:100",
        })
    end
end


minetest.register_node("pmb_muskets:muzzleflash_node", {
    description = "Muzzle Flash",
    groups = { item_underworld_fog = 1, underworld = 1, solid = 0, suffocates = 0 },
    tiles = {"pmb_underworld_fog.png^[colorize:#ffaa6605:255"},
    use_texture_alpha = "blend",
    -- drawtype = 'liquid',
    paramtype = 'light',
    drawtype = "airlike",
    floodable = true,
    pointable = false,
    -- move_resistance = 1,
    walkable = false,
    buildable_to = true,
    drop = "",
    light_source = 14,
    on_construct = function(p)
        minetest.after(0.1, function(pos)
            local node = minetest.get_node(pos)
            if node.name == "pmb_muskets:muzzleflash_node" then
                minetest.dig_node(pos)
            end
        end, p)
    end
})

minetest.register_abm({
    nodenames = {"pmb_muskets:muzzleflash_node"},
    interval = 1.0,
    chance = 2,
    action = function(pos, node, active_object_count, active_object_count_wider)
        minetest.dig_node(pos)
    end
})

local tex = "pmb_muskets_shot.png"
minetest.register_entity("pmb_muskets:musket_shot_ENTITY", {
	physical = false,
	timer = 0,
	textures = {tex, tex, tex, tex, tex, tex,},
    visual = "sprite",
	visual_size = {x=0.5, y=0.5},
	collisionbox = {-0.2, -0.2, -0.2, 0.2, 0.2, 0.2,},
    use_texture_alpha = true,
	pointable = false,
    _last_pos = false,
    _shooter = nil,
    _dir = nil,
    _speed = 200,
    _lifetime = 2,
    _damage = {fleshy = 1},
    _flags = {init = true},
    _bullet_drop = 0,
    on_step = function(self, dtime, moveresult)
        self.timer = self.timer + dtime
        local pos = self.object:get_pos()
        if not self._dir then return end
        if (not self._last_pos) then
            self._last_pos = pos
            self.object:set_velocity(vector.multiply(self._dir, self._speed))
            return
        end
        local vel = self.object:get_velocity()
        vel = vector.multiply(vel, 0.97)
        vel.y = vel.y + dtime * self._bullet_drop
        self.object:set_velocity(vel)

        local collided = false
        local ray = minetest.raycast(self._last_pos, pos, true, false)
        -- local ray = minetest.raycast(vector.add(pos), pos, true, false)
        local obj
        for pointed_thing in ray do
            local used_up = false
            if pointed_thing.type == "node" then
                collided = true
                pos = pointed_thing.intersection_point
                self.object:set_pos(pos)
                used_up = true
                break
            elseif pointed_thing.type == "object" and pointed_thing.ref ~= self._shooter then
                obj = pointed_thing.ref
                local ent = obj:get_luaentity()
                if ent and ent._invulnerable then break end
                pos = pointed_thing.intersection_point
                self.object:set_pos(pos)
                break
            end
        end

        if not collided and obj then
            collided = true
        end

        if obj then
            obj:punch(self.object, 1.0, {
                full_punch_interval = 1.0,
                damage_groups = self._damage
            }, vector.normalize(vel))
        end

        if self.timer > self._lifetime then self.object:remove() self._removed = false end
        if collided and not self._removed then
            pmb_muskets.do_particles(pos, 40)
            pmb_muskets.do_smoke_particles(pos, 10, vector.normalize(vector.multiply(vel, -2)))
            -- minetest.log("hit "..pos.x)
            minetest.sound_play(("pmb_muskets_hit_ricochet"), {
                gain = 0.8,
                pos = self.object:get_pos(),
                max_hear_distance = 20,
                pitch = (math.random()*0.1) + 0.90
            })
            self.object:remove()
            self._removed = true
        end
        self._last_pos = self.object:get_pos()
    end
})
