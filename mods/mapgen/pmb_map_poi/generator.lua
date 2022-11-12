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



local seed = 71
function pmb_map_poi.PRNG(s)
    if s == 0 then s = 23867 end
    s = s + seed
    return ((s*2319047243678)%12937987771) / 12937987771
end

-- local chance = 0.001
-- local count = 0
-- local list = {}
-- for i=0, 100000000 do
--     local k = pmb_map_poi.PRNG(i)
--     if k < chance then
--         count = count + 1
--     end
-- end
-- minetest.log(count.." hits out of 100,000,000 which is a "..(count/100000000).." chance and should be "..chance)

function pmb_map_poi.get_node_num(pos)
    return (pos.x/8778691 + pos.y*59 + pos.z*27) % 291078456
end



-- Set the 3D noise parameters for the terrain.

local np_terrain = {
	offset = -0.3,
	scale = 1,
	spread = {x = 200, y = 200, z = 200},
	seed = 5900033,
	octaves = 5,
	persist = 0.63,
	lacunarity = 2.0,
	--flags = ""
}
local np_mask = {
	offset = -0.2,
	scale = 1,
	spread = {x = 2000, y = 2000, z = 2000},
	seed = 6546,
	octaves = 5,
	persist = 0.63,
	lacunarity = 2.0,
	--flags = ""
}



local c_sandstone = minetest.get_content_id("pmb_stone:stone")
local c_water     = minetest.get_content_id("pmb_nodes_surface:water_source")

-- content_id = {}
-- node_id = {
-- 	water = "default:water_source",
-- 	stone = "default:stone",
-- }
-- for cname, node_name in pairs(node_id) do
-- 	content_id[cname] = minetest.get_content_id(node_name)
-- end

-- --[...]

-- if data[i] == content_id.stone then
-- 	--[...]
-- end

-- noise object, will be created the first time and then reused
local perlin_map = nil
local perlin_mask_map = nil

-- noise buffer
local perlin_terrain = {}
local perlin_mask = {}

-- data buffer table
local terrain_data = {}

function pmb_map_poi.on_generate_2(minp, maxp, seed)
	if minp.y < 30 or minp.y > 300 then return false end

	-- side length of a mapchunk
	local sidelen = maxp.x - minp.x + 1
	local permapdims3d = {x = sidelen, y = sidelen, z = sidelen}
	-- Create the perlin map noise object once only, during the generation of
	-- the first mapchunk when 'perlin_map' is 'nil'.
	perlin_map = perlin_map or
		minetest.get_perlin_map(np_terrain, permapdims3d)
	perlin_mask_map = perlin_mask_map or
		minetest.get_perlin_map(np_mask, permapdims3d)
	-- make flat array of noise values
	perlin_map:get_3d_map_flat(minp, perlin_terrain)
	perlin_mask_map:get_3d_map_flat(minp, perlin_mask)

	-- get voxelmanip
	local vm, emin, emax = minetest.get_mapgen_object("voxelmanip")
	-- 'area' is used later to get the voxelmanip indexes for positions.
	local area = VoxelArea:new{MinEdge = emin, MaxEdge = emax}
	-- get the now calculated data from the perlin generator
	vm:get_data(terrain_data)

	-- noise index for the flat array of noise values
	local ni = 1
	for z = minp.z, maxp.z do
	for y = minp.y, maxp.y do
		-- get the LVM index
		local vi = area:index(minp.x, y, z)
		for x = minp.x, maxp.x do
			-- get the noise value at this index
			local density_noise = perlin_terrain[ni]
			local noise_mask = perlin_mask[ni]
			local density_gradient = 0
            if y < 100 then
                density_gradient = (y-100)/100
            end
			if density_noise + density_gradient > 0
			and noise_mask > 0 then
				terrain_data[vi] = c_sandstone
			elseif y <= 1 then
				-- data[vi] = c_water
			end

			-- noise index
			ni = ni + 1
			vi = vi + 1
		end
	end
	end

	vm:set_data(terrain_data)
	minetest.generate_decorations(vm)
	minetest.generate_ores(vm)
	vm:calc_lighting()
	vm:write_to_map()
	vm:update_liquids()
end

minetest.register_on_generated(pmb_map_poi.on_generate_2)

function pmb_map_poi.register_structure(self)
	local data = pmb_map_poi.data
	local node_name = ("pmb_map_poi:"..self.name)
	if not minetest.registered_nodes[node_name] then
		self.node = pmb_map_poi.get_new_node(self.name)
	else
		self.node = node_name
	end
	minetest.register_abm({
		nodenames = {node_name},
		interval = 1.0,
		chance = 1,
		action = function(pos, node, active_object_count, active_object_count_wider)
			minetest.set_node(pos, {name="air"})
			if self.on_generate(pos) then
				--
			end
		end
	  })
	data[self.name] = self
end
function pmb_map_poi.get_new_node(name)
	local node_name = ("pmb_map_poi:"..name)
	minetest.register_node(node_name, {
		description = name,
		drawtype = "normal",
		walkable = false,
		tiles = {"air.png"},
		groups = { not_in_creative_inventory = 1, },
		sounds = {},
	})
	return name
end

pmb_map_poi.register_structure({
	name = "house_group",
	new_node = true,
	on_generate = function(pos)
		-- local p1 = vector.offset(pos, -8, -8,-8)
		-- local p2 = vector.offset(pos,  8,  8, 8)
		-- for z = p1.z, p2.z do
		-- for y = p1.y, p2.y do
		-- 	for x = p1.x, p2.x do
		-- 		minetest.set_node({x=x,y=y,z=z}, {name="pmb_stone:stone"})
		-- 	end
		-- end
		-- end
		minetest.log("yay")
		for i=1, 10 do
			local p = vector.offset(pos, math.random(-20,20), math.random(-20,20), math.random(-20,20))
			minetest.set_node(p, {name="pmb_wood:oak_leaves"})
			minetest.set_node(vector.offset(p, 0,1,0), {name="pmb_wood:oak_log"})
		end
	end,
})
