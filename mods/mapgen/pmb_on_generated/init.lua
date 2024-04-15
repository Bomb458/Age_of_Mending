local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)

pmb_on_generated = {}

pmb_on_generated.cid_after_generated_callbacks = {}
local cidcalls_after = pmb_on_generated.cid_after_generated_callbacks
pmb_on_generated.cid_on_generated_callbacks = {}
local cidcalls_on = pmb_on_generated.cid_on_generated_callbacks

minetest.register_on_mods_loaded(function()
    for nodename, def in pairs(minetest.registered_nodes) do
        if def.after_generated then
            local cid = minetest.get_content_id(nodename)
            cidcalls_after[cid] = def.after_generated
        end
        if def.on_generated then
            local cid = minetest.get_content_id(nodename)
            cidcalls_on[cid] = def.on_generated
        end
    end
end)

-- local avgtime = 0
local data = {}
local after_generated = function(minp, maxp, seed)
    local chi = vector.new(
        ((minp.x - 48)/80),
        ((minp.y - 48)/80),
        ((minp.z - 48)/80)
    )
    minetest.log(tostring(chi))
    -- local cl = os.clock()
	local vm, emin, emax = minetest.get_mapgen_object("voxelmanip")
	local area = VoxelArea:new{MinEdge = emin, MaxEdge = emax}

    local after = {}
	vm:get_data(data)
	for z = minp.z, maxp.z do
	for y = minp.y, maxp.y do
		local di = area:index(minp.x, y, z)
		for x = minp.x, maxp.x do
            -- after_generated
            local callback = cidcalls_after[data[di]]
            if callback then
                table.insert(after, {
                    callback,
                    vector.new(x, y, z),
                })
            end
            -- on_generated
            callback = cidcalls_on[data[di]]
            if callback then
                callback(vector.new(x, y, z), vm)
            end
			di = di + 1
		end
	end end
    -- actually run the after_generated calls
    for i, callback in ipairs(after) do
        callback[1](callback[2])
    end
    -- vm:set_data(data)
	vm:calc_lighting()
	vm:write_to_map()
	vm:update_liquids()
    -- avgtime = ((avgtime * 9) + (os.clock()-cl)) * 0.1
    -- minetest.log(avgtime)
end
minetest.register_on_generated(after_generated)
