pmb_weather = {}

pmb_weather.registered_weathers = {}

local active_weathers = {}

local spawners = {}

local check_interval = 5

local test_weather = {
	on_start = function() end,
	on_end = function() end,
	random_events = {
		{
			chance = 5 , --chance per check interval
			function() end,
		}
	},
	duration_min = 400, --random interval of how long the weather will be active
	duration_max = 800,
	reach_min = 150, --random interval of how far the weather zone goes
	reach_max = 150,
	biomes = { "Test" },
	comes_after = {}, --list of weathers that preceed this one (doing it this way around makes it possible to add new weathers to the cycle without editing the old)
	spawners = {
		{
			amount = 500,
			time=0,
			minpos = vector.new(-15,2,-15),
			maxpos = vector.new(15,7,15),
			minvel = vector.new(-1,-17,-1),
			maxvel = vector.new(1,-8,1),
			minacc = vector.new(0,0,0),
			maxacc = vector.new(0,-0.5,0),
			minexptime = 1,
			maxexptime = 4,
			minsize = 4,
			maxsize= 10,
			collisiondetection = true,
			collision_removal = true,
			vertical = true,
			texture = "pmb_weather_rain.png",
		}
	},
	random_sounds = {},
	ambient_sound = "",
	sky = {}
}

function pmb_weather.register_weather(name,w)
	pmb_weather.registered_weathers[name] = w
end

local function clear_player(name)
	if not spawners[name] then spawners[name] = {} end
	for k,sp in pairs(spawners[name]) do
		minetest.delete_particlespawner(sp)
		spawners[name][k] = nil
	end
end

local function send_to_player(player,weather)
	local name = player:get_player_name()
	if weather.spawners then
		if spawners[name] and #spawners[name] > 0 then return false end
		spawners[name] = {}
		for _,sp in pairs(weather.spawners) do
			sp.playername = name
			sp.attached = player
			table.insert(spawners[name],minetest.add_particlespawner(sp))
		end
	end
	return true
end

local function check_player(player)
	local b = "Test"
	for p,w in pairs(active_weathers) do
		local wpos = minetest.get_position_from_hash(p)
		if wpos and vector.distance(wpos,player:get_pos()) < w.reach and table.indexof(w.biomes,b) ~= -1 then
			return w
		end
	end
end

local function set_weather(pos,w)
	local p = minetest.hash_node_position(vector.round(pos))
	--if not w then return end
	active_weathers[p] = table.copy(w)
	active_weathers[p].duration = math.random(w.duration_min,w.duration_max)
	active_weathers[p].reach = math.random(w.reach_min,w.reach_max)
	active_weathers[p].time_started = os.time()
	minetest.log("action","weather set at "..minetest.pos_to_string(pos))
	--minetest.log(dump(w))
end

local function get_next_weather(p)
	local b = "Test"
	for _,w in pairs(pmb_weather.registered_weathers) do
		if table.indexof(w.biomes,b) > 0 then return w end
	end
end


local etime = 0
minetest.register_globalstep(function(dtime)
	etime = etime + dtime
	if etime < check_interval then return end
	local players = minetest.get_connected_players()
	for _,player in pairs(players) do
		local w = check_player(player)
		if w then send_to_player(player,w)
		else
			local pos = player:get_pos()
			local nxt = get_next_weather(pos,w)
			if nxt then
				set_weather(pos,nxt)
			end
		end
	end
	for p,w in pairs(active_weathers) do
		if os.time() - w.time_started > w.duration then
			active_weathers[p] = nil
		end
	end
end)

pmb_weather.register_weather("clear",{
	duration_min = 400, --random interval of how long the weather will be active
	duration_max = 800,
	reach_min = 1500, --random interval of how far the weather zone goes
	reach_max = 1500,
	biomes = { "Test" },
})

pmb_weather.register_weather("rain",test_weather)

minetest.register_chatcommand("weather_test",{
	privs = {debug = true},
	func = function(n,p)
		local pl=minetest.get_player_by_name(n)
		set_weather(pl:get_pos(),pmb_weather.registered_weathers["rain"])
	end
})
