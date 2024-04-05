local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_on_generated = {}

pmb_on_generated.content_id_callbacks = {}
local cidcalls = pmb_on_generated.content_id_callbacks

minetest.register_on_mods_loaded(function()
    for nodename, def in pairs(minetest.registered_nodes) do
        if def.on_generated then
            local cid = minetest.get_content_id(nodename)
            pmb_on_generated.content_id_callbacks[cid] = def.on_generated
        end
    end
end)

local data = {}
minetest.register_on_generated(function(minp, maxp, seed)
	local vm, emin, emax = minetest.get_mapgen_object("voxelmanip")
	local area = VoxelArea:new{MinEdge = emin, MaxEdge = emax}

    local after = {}
	vm:get_data(data)
	for z = minp.z, maxp.z do
	for y = minp.y, maxp.y do
		local di = area:index(minp.x, y, z)
		for x = minp.x, maxp.x do
            local callback = cidcalls[data[di]]
            if callback then
                table.insert(after, {
                    callback,
                    vector.new(x, y, z),
                })
            end
			di = di + 1
		end
	end end
    -- vm:set_data(data)
	-- vm:calc_lighting()
	-- vm:write_to_map()
	-- vm:update_liquids()
    for i, callback in ipairs(after) do
        callback[1](callback[2])
    end
end)
