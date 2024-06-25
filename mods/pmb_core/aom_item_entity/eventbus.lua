
local l = {}
aom_item_entity.eventbus_register = l

local function remove(array, index)
    array[index] = array[#array]
    table.remove(array, #array)
end

function aom_item_entity.LISTEN(tag, callback)
    if l[tag] == nil then l[tag] = {} end
    table.insert(l[tag], callback)
end

function aom_item_entity.SIGNAL(tag, ...)
    tag = l[tag]
    if not tag then return end
    for i, callback in ipairs(tag) do
        local val = callback(...)
        if val == "_cancel" then
            return "_cancel"
        end
    end
end
