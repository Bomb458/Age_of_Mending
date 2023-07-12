local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)


function gm_windmills.place_island(pos)
end

local callback_on_complete

function gm_windmills.sch(name)
    return (mod_path .. DIR_DELIM .. "schematics" .. DIR_DELIM .. name .. ".mts")
end

function gm_windmills.random_schem(seed)
    local i = math.random(1, 4)
    return gm_windmills.sch("gm_windmills_"..i)
end

local function test_callback(calls_remaining)
    if calls_remaining == 0 and callback_on_complete then
        callback_on_complete()
        callback_on_complete = nil
    end
end

local function indextopos(i)
end
local function postoindex(p)
end

local perlin = {
    np1 = {
        name = "np1",
        np = {
            offset = 0.5,
            scale = 0.5,
            spread = {x = 16, y = 4, z = 16},
            seed = 67549 + minetest.get_mapgen_setting("seed"),
            octaves = 2,
            persist = 0.1,
            lacunarity = 2.1,
        },
        perlin = nil,
        data = {},
    },
    np2 = {
        name = "np2",
        np = {
            offset = -0.0,
            scale = 1.0,
            spread = {x = 8, y = 8, z = 8},
            seed = 7657 + minetest.get_mapgen_setting("seed"),
            octaves = 2,
            persist = 0.1,
            lacunarity = 2.1,
        },
        perlin = nil,
        data = {},
    },
    ngrass = {
        name = "ngrass",
        np = {
            offset = 0.2,
            scale = 0.8,
            spread = {x = 4, y = 3, z = 4},
            seed = 7657 + minetest.get_mapgen_setting("seed"),
            octaves = 2,
            persist = 0.0,
            lacunarity = 1.954,
        },
        perlin = nil,
        data = {},
    },
}

function gm_windmills.generate_islands(seed)
    -- local placepos = vector.offset(gm_windmills.game_origin, 0, -8, 0)
    -- minetest.place_schematic(placepos, gm_windmills.sch("gm_windmills_start"), "random", {}, true, "place_center_x, place_center_z")

    -- for i=1, 8 do
    --     placepos = vector.offset(gm_windmills.game_origin,
    --         math.random(-20, 20),
    --         math.random(-16, -8),
    --         math.random(-20, 20)
    --     )
    --     local schem = gm_windmills.random_schem(seed)
    --     minetest.place_schematic(placepos, schem, "random", {}, true, "place_center_x, place_center_z")
    -- end

    local placepos = vector.offset(gm_windmills.game_origin, 0, 0, 0)
    minetest.place_schematic(placepos, gm_windmills.sch("gm_windmills_start"), "random", {}, true, "place_center_x, place_center_z")

    local vm = minetest.get_voxel_manip()
    local emin, emax = vm:read_from_map(gm_windmills.minp, gm_windmills.maxp)
    local va = VoxelArea:new{
        MinEdge = emin,
        MaxEdge = emax
    }
    local data = vm:get_data()

    local dist_factor = 30*10

    local cid = {
        stone = minetest.get_content_id("pmb_stone:stone"),
        dirt = minetest.get_content_id("pmb_soil:dirt"),
        grass = minetest.get_content_id("pmb_soil:grass"),
        barrier = minetest.get_content_id("pmb_util:barrier"),
    }

    local permapdims3d = {
        x = gm_windmills.maxp.x - gm_windmills.minp.x,
        y = gm_windmills.maxp.y - gm_windmills.minp.y,
        z = gm_windmills.maxp.z - gm_windmills.minp.z,
    }
    local _i = 1
    for name, p in pairs(perlin) do
        _i = _i + 791
        p.np.seed = _i + (seed or math.random(12387))
        p.perlin = minetest.get_perlin_map(p.np, permapdims3d)
        p.data3d = p.perlin:get_3d_map(gm_windmills.minp)
    end

    local _size = vector.subtract(gm_windmills.maxp, gm_windmills.minp)
    for z=1, _size.z do
    for x=1, _size.x do
    local since_air = 0
    for y=_size.y, 1, -1 do
        repeat
            -- local vi = va:index(x, y, z)
            local p = vector.new(x, y, z)
            local absp = vector.add(p, gm_windmills.minp.x)
            local vi = va:indexp(absp)

            if x == 1 or y == 1 or z == 1 or x == _size.x or y == _size.y or z == _size.z then
                data[vi] = cid.barrier
                break
            end

            local d = math.max(math.min(dist_factor / (
                (p.x - _size.x*0.5) * (p.x - _size.x*0.5) +
                (p.y - _size.y*0.5) * (p.y - _size.y*0.5) * 10 +
                (p.z - _size.z*0.5) * (p.z - _size.z*0.5)), 1), 0)
            local nv1 = perlin.np1.data3d[z][y][x] or 0
            local nv2 = perlin.np2.data3d[z][y][x] or 0
            local nvgrass = perlin.ngrass.data3d[z][y][x] or 0

            local total_nv = (nv1 + nv2) * d

            if total_nv < 0.8 then
                since_air = 0
                break
            end

            since_air = since_air + 1

            if nvgrass < 0.2 then
                if since_air <= 1 then
                    data[vi] = cid.grass
                    break
                elseif since_air <= 3 and nvgrass < 0.1 then
                    data[vi] = cid.dirt
                    break
                end
            end

            data[vi] = cid.stone
        until true
    end
    end
    end

    vm:set_data(data)
    vm:write_to_map()
end

function gm_windmills.on_generate_block(blockpos, action, calls_remaining, param)
    if action == minetest.EMERGE_ERRORED or action == minetest.EMERGE_CANCELLED then
        test_callback(calls_remaining)
        return
    end
    test_callback(calls_remaining)
end

function gm_windmills.regenerate(seed, callback)
    minetest.log("regenerating")
    callback_on_complete = callback
    minetest.delete_area(gm_windmills.minp, gm_windmills.maxp)
    minetest.emerge_area(gm_windmills.minp, gm_windmills.maxp, gm_windmills.on_generate_block, {seed=seed})
end
