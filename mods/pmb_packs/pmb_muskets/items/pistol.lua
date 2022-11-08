local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)



local function do_particles(self, n)
    local pos = self.object:get_pos()
    local va = 0.5
    n = n or 10
    for i = 1, n do
        minetest.add_particle({
            pos = vector.offset(pos, (math.random() * va)-va/2, (math.random() * va)-va/2, (math.random() * va)-va/2),
            velocity = vector.new((math.random()-0.5)*5,(math.random()-0.5)*5,(math.random()-0.5)*5),
            expirationtime = math.random() * 0.5,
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

local function use_musket(itemstack, user, pointed_thing)
    local uses = 128
    if itemstack:get_wear() >= 65536 - 1 then return end
    if not user:is_player() then return itemstack end
    local dir = user:get_look_dir()
    local pos = user:get_pos()
    -- local ct = player_info.get(user)
    -- if ct and ct.ctrl.sneak then return itemstack end

    -- itemstack:take_item()
    pos = vector.offset(pos, 0, 1.3, 0)
    pos = vector.add(pos, dir)
    local object = minetest.add_entity(pos, "pmb_muskets:musket_shot_ENTITY")
    local ent = object:get_luaentity()
    if ent then
        ent._shooter = user
        ent._damage = {fleshy = 8, cracky = 4, }
    end
    minetest.sound_play(("pmb_muskets_shot"), {
        gain = 1.5,
        pos = object:get_pos(),
        object = object,
        pitch = (math.random()*0.2) + 0.9
    })
    do_smoke_particles(pos, 20, dir)
    object:set_velocity(vector.multiply(dir, 50))
    return itemstack
end

minetest.register_tool("pmb_muskets:pistol", {
    description = S("Pistol"),
    inventory_image = "pmb_muskets_pistol.png",
    tool_capabilities = {
        groupcaps = {
            magicky = {
                times = { 0.2},
                uses = 128,
            },
        },
		damage_groups = { fleshy = 4 },
    },
    groups = { musket = 1 },
    -- on_secondary_use = use_musket,
    -- on_use = use_musket,
})
minetest.register_tool("pmb_muskets:pistol_loaded", {
    description = S("Pistol"),
    inventory_image = "pmb_muskets_pistol_loaded.png",
    wield_image = "pmb_muskets_pistol.png",
    tool_capabilities = {
        groupcaps = {
            magicky = {
                times = { 0.2},
                uses = 128,
            },
        },
		damage_groups = { fleshy = 4},
    },
    groups = { musket = 1 },
    on_secondary_use = use_musket,
    -- on_use = use_musket,
})
if true then
    local m = "group:planks"
    local g = "group:ingot"
    minetest.register_craft({
        output = "pmb_muskets:pistol",
        recipe = {
        {g, g, g},
        {m, g,""},
        },
    })
    local s = "pmb_muskets:pistol"
    minetest.register_craft({
        output = "pmb_muskets:pistol_loaded",
        recipe = {
        {s, g},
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
    on_step = function(self, dtime, moveresult)
        self.timer = self.timer + dtime
        local pos = self.object:get_pos()
        if self._last_pos == false then self._last_pos = pos return end
        local vel = self.object:get_velocity()
        vel = vector.multiply(vel, 0.98)
        self.object:set_velocity(vel)

        local fdir = vector.new(
            math.sin((0.7 * self.timer) % 6.28),
            math.cos((0.9 * self.timer) % 6.28),
            math.cos((1 * self.timer) % 6.28)
        )
        self.object:set_rotation(fdir)

        local collided = false
        local obj = (moveresult and moveresult.collisions) and moveresult.collisions.object
        if not collided
        and (minetest.registered_nodes[minetest.get_node(pos).name].walkable
            or obj) then
            collided = true
        end

        if obj then
            obj:punch(self.object, 1.0, {
                full_punch_interval = 1.0,
                damage_groups = self._damage or {fleshy = 8}
            }, vector.normalize(vel))
        end

        if self.timer > 5 then collided = true self._removed = false end
        if collided and not self._removed then
            do_particles(self)
            self.object:remove()
            self._removed = true
        end
        self._last_pos = pos
    end
})
