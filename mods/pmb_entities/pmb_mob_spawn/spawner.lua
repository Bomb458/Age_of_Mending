

local me = pmb_mob_spawn

function me.mob_spawn_step(dtime)
    -- for each player, find places near them to spawn stuff
end

function me.is_cap_exceded(mob_name)
    for _, groupname in pairs(pmb_mob_spawn.mob[mob_name].groups) do
        if pmb_mob_spawn.cap[groupname].cur > pmb_mob_spawn.cap[groupname].max then
            return true
        end
    end
    return false
end

-- pick a mob based on the location
function me.get_spawn_mob(pos, choosefrom)
    if not me.has_player_in_range(pos, me.spawn_dist.min, me.spawn_dist.max) then return false end
    local test_in = choosefrom or pmb_mob_spawn.mob_index
    for try=0, 10 do
        local i = math.random(1, #test_in)
        local mob_name = test_in[i]
        local mob_reg = pmb_mob_spawn.mob[mob_name]
        if not mob_reg then break end

        if me.is_cap_exceded(mob_name) then break end

        if mob_reg.can_spawn and not mob_reg.can_spawn(pos) then
            break
        end
        return mob_name
    end
    return false
end

function me.add_to_cap(mob_name)
    if not pmb_mob_spawn.mob[mob_name] then return false end
    for _, groupname in pairs(pmb_mob_spawn.mob[mob_name].groups) do
        pmb_mob_spawn.cap[groupname].cur = pmb_mob_spawn.cap[groupname].cur + 1
    end
end
function me.take_from_cap(mob_name)
    if not pmb_mob_spawn.mob[mob_name] then return false end
    if not pmb_mob_spawn.mob[mob_name] then
        minetest.log(mob_name)
        return false
    end
    for _, groupname in pairs(pmb_mob_spawn.mob[mob_name].groups) do
        pmb_mob_spawn.cap[groupname].cur = pmb_mob_spawn.cap[groupname].cur - 1
    end
end
function me.reset_cap()
    for groupname, group in pairs(pmb_mob_spawn.cap) do
        if not group.cur or group.cur == 0 then
        else
            group.cur = 0
        end
    end
end
function me.recalculate_cap()
    me.reset_cap()
    for _, self in pairs(minetest.luaentities) do
        if self.name and pmb_mob_spawn.mob[self.name] then
            me.add_to_cap(self.name)
        end
    end
end

-- try to spawn a random mob at a location
function me.spawn_mob_at(pos)
    local mob_name = me.get_spawn_mob(pos)
    if (not mob_name) or not minetest.registered_entities[mob_name] then return false end

    local mob_obj = minetest.add_entity(pos, mob_name)
    me.add_to_cap(mob_name)
    local self = mob_obj:get_luaentity()

    -- do the mob's spawn func
    if pmb_mob_spawn.mob[mob_name].on_spawn then
        pmb_mob_spawn.mob[mob_name].on_spawn(self, pos)
    end

    return self
end

function me.find_ground_at(pos, max_search)
    for i=0, max_search or 20 do
        local p = vector.offset(pos, 0, -i, 0)
        if minetest.registered_nodes[minetest.get_node(p).name].walkable then
            return vector.offset(pos, 0, -i + 1, 0)
        end
    end
    return false
end

function me.can_despawn(self)
    local name = self.name
    local pos = self.object:get_pos()
    if self._no_despawn == true then return false end
    -- force to despawn after a certain dist
    if pos and not pmb_mob_spawn.has_player_in_range(pos, 0, me.despawn_dist_force) then
        return true
    -- don't despawn if close to player
    elseif pos and pmb_mob_spawn.has_player_in_range(pos, 0, me.despawn_dist) then
        return false
    end
    -- figure out based on the custom func if it can despawn
    local can_despawn = (pmb_mob_spawn.mob[name].can_despawn and pmb_mob_spawn.mob[name].can_despawn(self)) or false
    -- do it slowly, by using a random chance
    if math.random() < me.despawn_chance and can_despawn then
        return true
    end
    -- if all else fails, don't despawn
    return false
end

function me.despawn_all()
    for _, self in pairs(minetest.luaentities) do
        if not self.name then break end
        if not pmb_mob_spawn.mob[self.name] then break end

        if me.can_despawn(self) then
            local name = self.name
            if self.on_death then
                self.on_death(self, nil)
            end
            self.object:remove()
            me.take_from_cap(name)
        end
    end
end

minetest.register_abm({
    label = "pmb_mob_spawn:main_spawner",
    nodenames = {"air"},
    neighbors = {"group:solid"},
    interval = 1,
    chance = 10000,
    action = function(pos, node, active_object_count, active_object_count_wider)
        if not me.enabled then return false end
        local ground = me.find_ground_at(pos)
        if not ground then return false end
        local mob = me.spawn_mob_at(ground)
        -- minetest.log(dump(minetest.luaentities))
    end
})

-- hard recalculate the mobcap sometimes
local recalc_timer = 4
minetest.register_globalstep(function(dtime)
    recalc_timer = recalc_timer - dtime
    if recalc_timer < 0 then
        me.recalculate_cap()
        recalc_timer = recalc_timer + (math.random()*10 + 5)
    end
end)

-- despawn mobs
local despawn_timer = 1
minetest.register_globalstep(function(dtime)
    despawn_timer = despawn_timer - dtime
    if despawn_timer < 0 then
        me.despawn_all()
        despawn_timer = despawn_timer + 1
    end
end)
