



local function push_sorted(list, val, key)
  local val_key = key(val)
  if not list[1] then
      table.insert(list, val)
      return list
  end
  for ind, tval in list do
      if val_key < key(tval) then
          table.insert(list, ind, val)
          return list
      elseif vector.equals(val.pos, tval.pos) then
          return list
      end
  end
end

local function smooth_path(path)
  local ret_path = {}
  local last_pos = nil
  for _, pos in ipairs(path) do
      if not last_pos then
          table.insert(ret_path, pos)
      elseif last_pos.y ~= pos.y then
          table.insert(ret_path, last_pos)
          table.insert(ret_path, pos)
      end
      last_pos = pos
  end
  return ret_path
end

-- Position format:
-- { pos = vector,
--   prev_pos = vector,
--   cost = float,
-- }
local function astar(s_pos, e_pos, min_cost, max_tries, max_queue, valid_node)
    if not max_tries then
        max_tries = 500
    end
    if not max_queue then
        max_queue = 1000
    end
    if not valid_node then
        function valid_node(nodepos, frompos)
            local offset = vector.subtract(nodepos, frompos)
            if offset.x == 0 and offset.z == 0 then
                return false
            end
            local node = minetest.get_node(nodepos)
            local nodedef = minetest.registered_nodes[node.name]
            if nodedef.walkable then
                return false
            end
            node = minetest.get_node(vector.offset(nodepos, 0, -1, 0))
            nodedef = minetest.registered_nodes[node.name]
            if not nodedef.walkable then
                return false
            end
            node = minetest.get_node(vector.offset(nodepos, 0, 1, 0))
            nodedef = minetest.registered_nodes[node.name]
            if nodedef.walkable then
                return false
            end
            if offset.x ~= 0 and offset.z ~= 0 then
                node = minetest.get_node(vector.offset(nodepos, -offset.x, 0, 0))
                nodedef = minetest.registered_nodes[node.name]
                if nodedef.walkable then
                    return false
                end
                node = minetest.get_node(vector.offset(nodepos, 0, 0, -offset.z))
                nodedef = minetest.registered_nodes[node.name]
                if nodedef.walkable then
                    return false
                end
            end
            return true
        end
    end
    if not min_cost then
        function min_cost(pos1, pos2)
            return vector.distance(pos1, pos2)
        end
    end
    local stack = { { pos = s_pos,
        prev_pos = nil,
        cost = 0, } }

    local function total_cost(pos)
        return min_cost(pos.pos, e_pos) + pos.cost
    end

    local closest = stack[1]
    local c_key = min_cost(stack[1].pos, e_pos)
    local iters = 0

    while stack[1] and min_cost(stack[1].pos, e_pos) > 1 and iters < max_tries do
        -- minetest.log(dump(stack))
        local from = table.remove(stack, 1)
        local to_add = {}
        for dx = -1, 1 do
            for dy = -1, 1 do
                for dz = -1, 1 do
                    local nodepos = vector.offset(from.pos, dx, dy, dz)
                    if valid_node(nodepos, from.pos) then
                        table.insert(to_add,
                            { pos = nodepos, prev_pos = from, cost = from.cost + min_cost(from.pos, nodepos) })
                    end
                end
            end
        end
        for _, val in ipairs(to_add) do
            local val_key = total_cost(val)
            local val_mkey = min_cost(val.pos, e_pos)
            if val_mkey < c_key then
                closest = val
                c_key = val_mkey
            end
            if not stack[1] then
                table.insert(stack, val)
            else
                for ind, tval in ipairs(stack) do
                    if val_key < total_cost(tval) then
                        table.insert(stack, ind, val)
                        break
                    end
                end
            end
        end
        for i = max_queue, #stack do
            stack[i] = nil
        end
        iters = iters + 1
        --minetest.log(dump(stack))
    end

    local path = {}
    local last_node = closest
    while not vector.equals(last_node.pos, s_pos) do
        table.insert(path, 1, last_node.pos)
        last_node = last_node.prev_pos
    end

    return path
end

local function astar_smooth(s_pos, e_pos, max_tries, min_cost)
    return smooth_path(astar(s_pos, e_pos, max_tries, min_cost))
end


----------------------------------------------------------
------------------| public funcs |------------------------
----------------------------------------------------------


function pmb_entity_api.min_cost_2d(pos1, pos2)
    return math.sqrt(((pos1.x - pos2.x) ^ 2) + ((pos1.z - pos2.z) ^ 2))
end

function pmb_entity_api.min_cost(pos1, pos2)
    return vector.distance(pos1, pos2)
end

function pmb_entity_api.get_roam_target(self, dtime, moveresult)
    local entdef = minetest.registered_entities[self.name]
    local p = self.object:get_pos()
    if not self._pmb_to_pos and entdef._pmb_wander and entdef._pmb_wander <= self._pmb_wander_timer then
        local r = math.random() * entdef._pmb_range
        local ang = math.random() * 6.29
        self._pmb_to_pos = vector.new(r * math.cos(ang) + p.x, p.y, r * math.sin(ang) + p.z)
        self._pmb_wander_timer = 0
        return true
    end
    return false
end

function pmb_entity_api.get_hostile_target(self, dtime, moveresult)
    local entdef = minetest.registered_entities[self.name]
    local p = self.object:get_pos()
    if entdef._pmb_hostile and next(entdef._pmb_hostile) ~= nil then
        if (not self._pmb_target) or vector.distance(self._pmb_target:get_pos(), p) > entdef._pmb_range then
            self._pmb_target = nil
            if not entdef._pmb_range then entdef._pmb_range = 1 end
            for _, obj in ipairs(minetest.get_objects_inside_radius(p, entdef._pmb_range)) do
                if obj ~= self.object and ((obj:get_luaentity() and entdef._pmb_hostile[obj:get_luaentity().name])
                or (obj:is_player() and entdef._pmb_hostile["player"])) then
                    self._pmb_target = obj
                    break
                end
            end
        end
        if self._pmb_target then
            self._pmb_to_pos = self._pmb_target:get_pos()
            if self._pmb_path_timer > 70 then
                self._pmb_path = nil
            end
        end
    end
    return (self._pmb_target ~= nil)
end

function pmb_entity_api.on_step(self, dtime, moveresult)
  local entdef = minetest.registered_entities[self.name]
  local p = self.object:get_pos()

    if not self._pmb_last_pos then
        self._pmb_last_pos = p
    end

    if not self._pmb_stuck_timer then
        self._pmb_stuck_timer = 0
    end
    if pmb_entity_api.min_cost_2d(self._pmb_last_pos, p) < 0.02 then
        self._pmb_stuck_timer = self._pmb_stuck_timer + 1
        --minetest.log(tostring(self._pmb_stuck_timer))
    else
        self._pmb_stuck_timer = 0
    end
    if self._pmb_stuck_timer > 70 then
        self._pmb_path = nil
        self._pmb_to_pos = nil
        self._pmb_stuck_timer = 0
    end

    if not self._pmb_wander_timer then
        self._pmb_wander_timer = 0
    end
    self._pmb_wander_timer = self._pmb_wander_timer + 1

    if not self._pmb_path_timer then
        self._pmb_path_timer = 0
    end
    self._pmb_path_timer = self._pmb_path_timer + 1

    if not entdef._pmb_range then
        entdef._pmb_range = 20
    end
end

function pmb_entity_api.get_default_movement(callable, cost)
    if not cost then
        cost = pmb_entity_api.min_cost
    end
    return function(self, dtime, moveresult)

        pmb_entity_api.on_step(self, dtime, moveresult)
        pmb_entity_api.do_state_timer(self, dtime)

        local v = self.object:get_velocity()
        v.y = v.y - (self._pmb_gravity or 9) * dtime
        self.object:set_velocity(v)

        callable(self, dtime, moveresult)

        if self._pmb_state and type(self._pmb_state.on_step) == "function" then
            self._pmb_state.on_step(self, dtime, moveresult)
        end
    end
end

local function clamp(num, min, max)
    return math.min(math.max(num, min), max)
end

function vector.clamp(v, min, max)
    return vector.new(
        clamp(v.x, min, max),
        clamp(v.y, min, max),
        clamp(v.z, min, max)
    )
end

local function vector_add_by_clamp(v, add, min, max)
    local axes = {"x", "y", "z"}
    for _, axis in pairs(axes) do
        if v[axis] < max and v[axis] > min then
            v[axis] = clamp(v[axis] + add[axis], min, max)
        end
    end
    return v
end
local function rotate_to(start, stop, step) -- BROKEN FUCK THIS
    local clo = (start - stop) %(math.pi*2)
    local acl = (start - (math.pi + stop)) %(math.pi*2)
    if step > math.abs(clo) then return start end
    if math.abs(clo) < math.abs(acl) then
        return math.min(start + step, stop) %(math.pi*2)
    else
        return math.max(start - step, stop) %(math.pi*2)
    end
end

function pmb_entity_api.face_movement_dir(self, dtime, params)
    if not params then params = {} end
    local vel = self.object:get_velocity()
    local old_yaw = self.object:get_yaw()-- + (params.offset or 0)
    local new_yaw = minetest.dir_to_yaw(vel) + (params.offset or 0)
    -- new_yaw = rotate_to(old_yaw, new_yaw, dtime*3) -- BROKEN FUCK THIS
    self.object:set_yaw((new_yaw))
    return true
end

function pmb_entity_api.face_target_dir(self, dtime, params)
    if not params then params = {} end
    if not self._pmb_target then return false end
    local p = self.object:get_pos()
    local t = self._pmb_target:get_pos()

    local dist = vector.distance(p, t)
    if dist > (params.distance or 5) then return false end

    local dir = vector.direction(p, t)
    local old_yaw = self.object:get_yaw()-- + (params.offset or 0)
    local new_yaw = minetest.dir_to_yaw(dir) + (params.offset or 0)
    -- new_yaw = rotate_to(old_yaw, new_yaw, dtime*3) -- BROKEN FUCK THIS
    self.object:set_yaw((new_yaw))
    return true
end


function pmb_entity_api.face_direction_automatic(self, dtime, params)
    if not pmb_entity_api.face_target_dir(self, dtime, params) then
        pmb_entity_api.face_movement_dir(self, dtime, params)
    end
end

function pmb_entity_api.find_path(self, forced)
    -- if there's no path, get one
    local p = self.object:get_pos()
    if forced or ((not self._pmb_path) or #self._pmb_path == 0)then
        if self._pmb_to_pos then
            self._pmb_path = astar(p, self._pmb_to_pos, nil, nil)
            self._pmb_path_timer = 0
        end
    end
    if not self._pmb_path or #self._pmb_path == 0 then
        return false
    else
        return true
    end
end

function pmb_entity_api.move_along_path(self, dtime)
    local vel = self.object:get_velocity()
    local p = self.object:get_pos()
    local entdef = minetest.registered_entities[self.name]

    if not pmb_entity_api.find_path(self, false) then return end

    -- if you're close to a point in the path, remove that point from the path
    if pmb_entity_api.min_cost_2d(p, self._pmb_path[1]) < 1.2 then
        table.remove(self._pmb_path, 1)
    end

    -- if that was the last point in the path, stop
    if #self._pmb_path == 0 then
        self._pmb_to_pos = nil
    -- otherwise calculate the direction and set the velocity
    else
        local next_pos = self._pmb_path[1]
        --minetest.log(dump(next_pos))
        local dir = vector.normalize(vector.subtract(next_pos, p))
        vel = vector_add_by_clamp(vel, vector.multiply(dir, (entdef._pmb_acceleration or 10) * dtime), -entdef._pmb_speed, entdef._pmb_speed)
        self._pmb_last_pos = p
    end
    vel.x = vel.x * 0.95
    vel.z = vel.z * 0.95
    self.object:set_velocity(vel)
end

function pmb_entity_api.set_my_animation(self, animation_name, overrides, from_blacklist)
    local object = self.object
    local entdef = minetest.registered_entities[self.name]

    if not overrides then overrides = {} end

    if not self._animation then self._animation = "idle" end

    -- don't allow or only allow some animations
    if type(from_blacklist) == "table" and from_blacklist[self._animation] then return false end
    -- stop if the animation isn't defined

    local anim = entdef._animations[animation_name]
    if not anim then return false end

    -- keep track of the animation
    self._animation = animation_name

    if anim.mesh then
        object:set_properties({ mesh = anim.mesh })
    end
    if anim.textures then
        object:set_properties({ textures = anim.textures })
    end

    if overrides.mesh then
        object:set_properties({ mesh = overrides.mesh })
    end
    if overrides.textures then
        object:set_properties({ textures = overrides.textures })
    end

    object:set_animation(
        overrides.frames or anim.frames or { x = 0, y = 0 },
        overrides.speed or anim.speed or 24,
        overrides.blend or anim.blend or 0,
        overrides.loop or anim.loop or true
    )
    return true
end
