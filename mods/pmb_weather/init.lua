local modpath = minetest.get_modpath(minetest.get_current_modname())

pmb_weather = {}

pmb_weather.registered_weathers = {}

pmb_weather.enabled = false

local active_weathers = {}

local spawners = {}
local sound_handles = {}

local check_interval = 5



function pmb_weather.register_weather(name,w)
	pmb_weather.registered_weathers[name] = w
end
dofile(modpath .. DIR_DELIM .. "regs.lua")


local function clear_player(name)
	if not spawners[name] then spawners[name] = {} end
	for k,sp in pairs(spawners[name]) do
		minetest.delete_particlespawner(sp,name)
	end
	spawners[name]= {}
	if sound_handles[name] and sound_handles[name]["ambient"] then
		minetest.sound_fade(sound_handles[name]["ambient"],0.1,0)
		sound_handles[name]["ambient"] = nil
	end
end

local function send_to_player(player,weather)
	local name = player:get_player_name()
	if weather.spawners then
		if spawners[name] and #spawners[name] > 0 then
			return false end
		spawners[name] = {}
		for _,sp in pairs(weather.spawners) do
			sp.playername = name
			sp.attached = player
			table.insert(spawners[name],minetest.add_particlespawner(sp))
		end
	end
	if weather.ambient_sound then
		if sound_handles[name] and #sound_handles[name] > 0 then return false end
		sound_handles[name] = {}
		local s = table.copy(weather.ambient_sound)
		s.to_player = name
		sound_handles[name]["ambient"] = minetest.sound_play(s.spec,s.params)
	end
	if weather.sky and #weather.sky ~= 0 then
		player:set_sky(weather.sky)
	else
		player:set_sky()
	end
	return true
end

local function check_player(player)
	local b = "Test"
	-- p is the position hash
	-- w is the weather table copy
	for p,w in pairs(active_weathers) do
		local wpos = minetest.get_position_from_hash(p)
		if wpos and vector.distance(wpos,player:get_pos()) < w.reach and
		( w.biomes == nil or table.indexof(w.biomes,b) ~= -1 ) then
			return w,p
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
	-- w is weather definition table
	for _,w in pairs(pmb_weather.registered_weathers) do
		if w.biomes == nil or table.indexof(w.biomes,b) > 0 then return w end
	end
end

minetest.register_on_joinplayer(function(player)
	player:set_lighting({ shadows = { intensity = tonumber(minetest.settings:get("pmb_shadow_intensity") or 0.33) } })
	player:set_sky({
		base_color = "#ffffff",
		type = "regular",
		--textures = {},
		clouds = true,
		sky_color = {
			day_sky = "#aaaaff" ,
			day_horizon = "#90d3f6",
			dawn_sky = "#aaaaff" ,
			dawn_horizon = "#90d3f6",
			night_sky = "#006bff" ,
			night_horizon = "#4090ff",
			indoors = "#646464",
			fog_sun_tint = "#f47d1d",
			fog_moon_tint = "#7f99cc",
			fog_tint_type = "default",
		}
	})
end)


local etime = check_interval - 0.5
minetest.register_globalstep(function(dtime)
	if not pmb_weather.enabled then return false end
	etime = etime + dtime
	if etime < check_interval then return end
	local players = minetest.get_connected_players()
	for _,player in pairs(players) do
		-- get w which is the weather table copy
		local w = check_player(player)
		-- set the weather for this player to the one you got
		if w then send_to_player(player,w)
		else
			clear_player(player:get_player_name())
			local p = player:get_pos()
			set_weather(p,get_next_weather(p))
		end
	end
	-- p is the hashed position of the weather
	-- w is the copy of the weather table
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
	base_color = "#ffffff",
	type = "regular",
	--textures = {},
	clouds = true,
	sky_color = {
		indoors = "#000000",
	},
})

minetest.register_chatcommand("weather",{
	privs = {debug = true},
	func = function(n,p)
		-- n: name, p:param
		local pl=minetest.get_player_by_name(n)
		clear_player(n)
		if pmb_weather.registered_weathers[p] then
			set_weather(pl:get_pos(),pmb_weather.registered_weathers[p])
			return true, "Weather "..tostring(p).." set"
		end
		return false, "Weather "..tostring(p).." not registered."
	end
})

minetest.register_chatcommand("weather_stop",{
	privs = {debug = true},
	func = function(n,p)
		-- n: name, p:param
		local pl=minetest.get_player_by_name(n)
		local w,ph = check_player(pl)
		clear_player(n)
		if ph then
			set_weather(minetest.get_position_from_hash(ph),pmb_weather.registered_weathers["clear"])
			-- clear the active weather for this region
			active_weathers[ph] = nil
		end
	end
})
