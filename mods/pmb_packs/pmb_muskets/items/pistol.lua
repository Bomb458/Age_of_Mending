local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)



local function do_particles(pos, n)
    local va = 0.5
    local vv = 3
    local vl = 5
    n = n or 10
    for i = 1, n do
        minetest.add_particle({
            pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
            velocity = vector.new(((math.random()-0.5)*vl)^vv,((math.random()-0.5)*vl)^vv,((math.random()-0.5)*vl)^vv),
            expirationtime = (math.random()/2) ^ 4,
            size = math.random() * 3,
            collisiondetection = false,
            vertical = false,
            texture = "pmb_muskets_smoke.png^[colorize:#ffff99:255",
            glow = 14,
        })
    end
end
local function do_smoke_particles(p, n, dir)
    local va = 1
    local vv = 0.9
    -- error("\n".."p value is "..dump(p).."\n".."dir value is "..dump(dir))
    for i = 1, n do
        local pos = vector.add(p, vector.multiply(dir, i*0.1))
        minetest.add_particle({
            pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
            velocity = vector.new((math.random()-0.5)*vv,(math.random()-0.5)*vv,(math.random()-0.5)*vv),
            expirationtime = math.random() * 2,
            size = math.random() * 9,
            collisiondetection = false,
            vertical = false,
            texture = "pmb_muskets_smoke.png^[opacity:150",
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

local function on_load(itemstack, user)
    minetest.sound_play(("pmb_muskets_pistol_cocked"), {
        gain = 0.15,
        pos = user:get_pos(),
        object = user,
        pitch = (math.random()*0.1) + 0.90
    })
end

local function use_musket(itemstack, user, pointed_thing)
    if not user:is_player() then return itemstack end

    pmb_muskets.start_reload(user)

    if itemstack:get_wear() > 0 then
        minetest.sound_play(("pmb_muskets_pistol_empty"), {
            gain = 1.5,
            pos = user:get_pos(),
            object = user,
            pitch = (math.random()*0.1) + 0.90
        })
        return itemstack
    end

    itemstack:set_name("pmb_muskets:pistol")
    itemstack:set_wear(65536 - 1)

    local dir = user:get_look_dir()
    if true then
        local d = 0.04
        dir = vector.offset(dir, (math.random()*d)-(d/2), (math.random()*d)-(d/2), (math.random()*d)-(d/2))
    end
    local pos = user:get_pos()
    -- local ct = player_info.get(user)
    -- if ct and ct.ctrl.sneak then return itemstack end

    pos = vector.offset(pos, 0, 1.3, 0)
    -- pos = vector.add(pos, dir)
    local yawpos = minetest.yaw_to_dir(user:get_look_yaw() - math.pi * 0.7)
    yawpos = vector.add(pos, yawpos)
    local object = minetest.add_entity(pos, "pmb_muskets:musket_shot_ENTITY")
    local ent = object:get_luaentity()
    if ent then
        ent._shooter = user
        ent._damage = {fleshy = 8, cracky = 4, }
        ent._dir = dir
    end
    minetest.sound_play(("pmb_muskets_pistol"), {
        gain = 1.5,
        pos = object:get_pos(),
        object = user,
        pitch = (math.random()*0.1) + 0.90
    })
    do_smoke_particles(yawpos, 10, dir)
    do_particles(yawpos, 10)
    local flashnode = minetest.get_node(yawpos)
    if flashnode.name == "air" then
        minetest.set_node(yawpos, {name="pmb_muskets:muzzleflash_node"})
    end
    return itemstack
end

minetest.register_tool("pmb_muskets:pistol", {
    description = S("Pistol"),
    inventory_image = "pmb_muskets_pistol_loaded.png",
    wield_image = "pmb_muskets_pistol.png^[transform3",
    tool_capabilities = {
		damage_groups = { fleshy = 1 },
    },
    groups = { musket = 1 },
    on_secondary_use = use_musket,
    on_place = use_musket,
    -- on_use = use_musket,
})
minetest.register_tool("pmb_muskets:pistol_loaded", {
    description = S("Pistol"),
    inventory_image = "pmb_muskets_pistol.png",
    wield_image = "pmb_muskets_pistol.png",
    tool_capabilities = {
		damage_groups = { fleshy = 1 },
    },
    groups = { musket = 1 },
    on_secondary_use = use_musket,
    on_place = use_musket,
    -- on_use = use_musket,
})
if true then
    local m = "group:item_bronze_sheet"
    local g = "group:item_iron_sheet"
    local b = "group:item_iron_bar"
    minetest.register_craft({
        output = "pmb_muskets:pistol_loaded",
        recipe = {
        {b, b, b},
        {m, g,""},
        },
    })
    local s = "pmb_muskets:pistol_loaded"
    minetest.register_craft({
        output = "pmb_muskets:pistol_loaded",
        recipe = {
        {s},
        },
    })
end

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
    on_step = function(self, dtime, moveresult)
        self.timer = self.timer + dtime
        local pos = self.object:get_pos()
        if not self._last_pos then
            self._last_pos = pos
            return
        end
        if self._dir then
            self.object:set_velocity(vector.multiply(self._dir, self._speed))
        end
        local vel = self.object:get_velocity()
        vel = vector.multiply(vel, 0.98)
        self.object:set_velocity(vel)

        local collided = false
        local ray = minetest.raycast(self._last_pos, pos, true, false)
        local obj
        for pointed_thing in ray do
            if pointed_thing.type == "node" then
                collided = true
                pos = pointed_thing.intersection_point
                self.object:set_pos(pos)
            elseif pointed_thing.type == "object" and pointed_thing.ref ~= self._shooter then
                obj = pointed_thing.ref
                pos = pointed_thing.intersection_point
                self.object:set_pos(pos)
            end
            break
        end

        if not collided and obj then
            collided = true
        end

        if obj then
            obj:punch(self.object, 1.0, {
                full_punch_interval = 1.0,
                damage_groups = self._damage or {fleshy = 8}
            }, vector.normalize(vel))
        end

        if self.timer > 2 then collided = true self._removed = false end
        if collided and not self._removed then
            do_particles(pos, 40)
            do_smoke_particles(pos, 10, vector.normalize(vector.multiply(vel, -2)))
            -- minetest.log("hit "..pos.x)
            self.object:remove()
            self._removed = true
        end
        self._last_pos = pos
    end
})

pmb_muskets.register_musket_reloader({
    name = "pmb_muskets:pistol",
    time = 4,
    loaded = "pmb_muskets:pistol_loaded",
    on_load = on_load,
    on_step = nil,
    require_wield = true,
    sneak_boost = 2,
    sprint_boost = 0,
})
