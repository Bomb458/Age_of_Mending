pmb_entity_api = {}

local function push_sorted(list, val, key)
    val_key = key(val)
    for ind, tval in list do
        if val_key < key(tval) then
            table.insert(list, ind, val)
            return
        elseif vector.equals(val.pos, tval.pos) then
            return
        end
    end
end

local function smooth_path(path)
    local ret_path = {}
    local last_pos = nil
    for _, pos in ipairs(path) do
        if not last_pos then
            table.insert(ret_path, pos)
        elseif last_pos.y ~- pos.y then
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
local function astar_smooth(s_pos, e_pos, max_tries, min_cost)
    if not max_tries then
        max_tries = 500
    end
    if not min_cost then
        function min_cost(pos1, pos2)
            return vector.distance(pos1, pos2)
        end
    end
    local stack = {{pos = s_pos,
                    prev_pos = nil,
                    cost = 0,}}
    local len = 1

    local function total_cost(pos)
        return min_cost(pos.pos) + pos.dist
    end

    while min_cost(stack[1].pos, e_pos) < 1 and len < max_tries do
        local from = table.remove(stack, 1)
        local to_add = {}
        for dx=-1,1 do
            for dy=-1,1 do
                for dz=-1,1 do
                    if dx==0 and dz==0 then
                        break
                    end
                    local nodepos = vector.add(from.pos, dx, dy, dz)
                    local node = minetest.get_node()
                    local nodedef = minetest.registered_nodes[node.name]
                    if not nodedef.walkable then
                        node = minetest.get_node(vector.add(nodepos, 0, -1, 0))
                        nodedef = minetest.registered_nodes[node.name]
                        if nodedef.walkable then
                            table.insert(to_add, {pos = nodepos, prev_pos = from, cost = from.cost + min_cost(from.pos, nodepos)})
                        end
                    end
                end
            end
        end
        len = len + table.maxn(to_add) - 1
        for _, val in ipairs(to_add) do
            push_sorted(stack, val, total_cost)
        end
    end

    local path = {}
    local last_node = stack[1]
    while not vector.equals(last_node.pos, s_pos) do
        table.insert(path, last_node.pos)
        last_node = last_node.prev_pos
    end

    return smooth_path(path)
end

local function min_cost_2d(pos1, pos2)
    return math.sqrt(math.pow(pos1.x-pos2.x, 2)+math.pow(pos1.z-pos2.z, 2))
end

-- Add _pmb_movement to override the movement algorithm
-- Use _pmb_hostile to make the entity attack other enities
-- If hostile, use _pmb_range to set the vision range
-- _pmb_speed to set mob speed

function pmb_entity_api.get_default_movement(callable)
    return function(self, dtime, moveresult)
        callable(self, dtime, moveresult)
        local p = self:get_pos()
        if not self._pmb_path then
            wander_pos = vector.offset(p.x+math.random(-20,20), p.y, p.z+math.random(-20,20))
            self._pmb_path = astar_smooth(p, wander_pos, nil, min_cost_2d)
        end
        if min_cost_2d(p, self._pmb_path[1]) < 1 then
            table.remove(self._pmb_path, 1)
        end
        if table.maxn(self._pmb_path)==0 then
            return
        end
        local next_pos = self._pmb_path[1]
        local dir = vector.normalize(vector.subtract(next_pos, p))
        self:move_to(vector.add(p, dir*dtime*self._pmb_movement), true)
    end
end