pmb_map_poi.world_path = minetest.get_worldpath()
pmb_map_poi.data_path = (pmb_map_poi.world_path .. DIR_DELIM .. "pmb_map_poi")
pmb_map_poi.data_file_path = (pmb_map_poi.data_path .. DIR_DELIM .. "data.lua")
pmb_map_poi.data = {}


function pmb_map_poi.load()
    local file = io.open(pmb_map_poi.data_file_path, "r")
    if not file then return false end
    local content = file:read("*a")
    pmb_map_poi.data = content
    file:close()
    return true
end

function pmb_map_poi.data_save()
    if not pmb_map_poi.checkdir() then error("File went missing! "..pmb_map_poi.data_file_path) end
    local file = io.open(pmb_map_poi.data_file_path, "w")
    file:write(pmb_map_poi.data)
    file:close()
    return true
end

function pmb_map_poi.init()
    if not pmb_map_poi.load() then
        minetest.mkdir(pmb_map_poi.data_path)
        minetest.safe_file_write(pmb_map_poi.data_file_path, "empty")
    end
end

local seed = 78824
function pmb_map_poi.PRNG(s)
    if s == 0 then s = 23867 end
    s = s + seed
    local r = ((s*2319047243678)%12937987771) / 12937987771
    return r
end

-- for i=0, 20 do
--     if pmb_map_poi.PRNG(129 * i) < 0.5 then
--         minetest.log("BANG")
--     else
--         minetest.log("FIZZ")
--     end
-- end
