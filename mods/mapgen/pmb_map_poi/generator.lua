pmb_map_poi.world_path = minetest.get_worldpath()
pmb_map_poi.data_path = (pmb_map_poi.world_path .. DIR_DELIM .. "pmb_map_poi")
pmb_map_poi.data_file_path = (pmb_map_poi.data_path .. DIR_DELIM .. "data.lua")
pmb_map_poi.data = ""


function pmb_map_poi.checkdir()
    local file = io.open(pmb_map_poi.data_file_path, "r")
    local content = file:read("*a")
    pmb_map_poi.data = content
    if not file then file:close() return false end
    file:close()
end

function pmb_map_poi.dir_init()
    minetest.mkdir(pmb_map_poi.data_path)
    minetest.safe_file_write(pmb_map_poi.data_file_path, "empty")
end
