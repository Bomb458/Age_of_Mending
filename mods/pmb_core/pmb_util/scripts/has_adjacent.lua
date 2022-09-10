
local adjacent = {
    [0] = vector.new( 0,-1, 0),
    [1] = vector.new( 0, 1, 0),
    [2] = vector.new( 1, 0, 0),
    [3] = vector.new(-1, 0, 0),
    [4] = vector.new( 0, 0, 1),
    [5] = vector.new( 0, 0,-1),
}

function pmb_util.has_adjacent(pos, group)
    local count = 0
    for i, offset in pairs(adjacent) do
    local p = vector.add(pos, offset)
    if minetest.get_item_group(minetest.get_node(p).name, group) ~= 0 then
        count = count + 1
    end
    end
    return count
end

function pmb_util.has_to_side(pos, group)
    local count = 0
    for i=2, #adjacent do
    local p = vector.add(pos, adjacent[i])
    if minetest.get_item_group(minetest.get_node(p).name, group) ~= 0 then
        count = count + 1
    end
    end
    return count
end

function pmb_util.has_vertically(pos, group)
    local count = 0
    for i=0, 1 do
    local p = vector.add(pos, adjacent[i])
    if minetest.get_item_group(minetest.get_node(p).name, group) ~= 0 then
        count = count + 1
    end
    end
    return count
end
