pmb_weather.register_weather("rain",{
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
	reach_min = 1500, --random interval of how far the weather zone goes
	reach_max = 1500,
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
--	ambient_sound = {
--		spec = {
--			name = "pmb_weather_rain_ambient",
--		},
--		params ={
--			loop = true,
--			gain = 1.0,  -- default
--		}
--	},
	sky = {
		base_color = "#aaaaaa",
		type = "regular",
		--textures = {},
		clouds = true,
		sky_color = {
			indoors = "#000000",
		},
	}
})

pmb_weather.register_weather("heavy_rain",{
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
	reach_min = 1500, --random interval of how far the weather zone goes
	reach_max = 1500,
	biomes = { "Test" },
	comes_after = {}, --list of weathers that preceed this one (doing it this way around makes it possible to add new weathers to the cycle without editing the old)
	spawners = {
		{
			amount = 1500,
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
--	ambient_sound = {
--		spec = {
--			name = "pmb_weather_rain_ambient",
--		},
--		params ={
--			loop = true,
--			gain = 1.7,  -- default
--		}
--	},
	sky = {
		base_color = "#aaaaaa",
		type = "regular",
		--textures = {},
		clouds = true,
		sky_color = {
			indoors = "#000000",
		},
	}
})

pmb_weather.register_weather("sandstorm",{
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
	reach_min = 1500, --random interval of how far the weather zone goes
	reach_max = 1500,
	biomes = { "Test" },
	comes_after = {}, --list of weathers that preceed this one (doing it this way around makes it possible to add new weathers to the cycle without editing the old)
	spawners = {
		{
			amount = 1500,
			time=0,
			minpos = vector.new(-15,2,-15),
			maxpos = vector.new(15,7,15),
			minvel = vector.new(-5,-5,-5),
			maxvel = vector.new(5,5,5),
			minacc = vector.new(-5,-5,-5),
			maxacc = vector.new(5,5,5),
			minexptime = 4,
			maxexptime = 10,
			minsize = 0.4,
			maxsize= 1.4,
			collisiondetection = true,
			collision_removal = true,
			vertical = false,
			texture = "^[colorize:#cfce4a",
		}
	},
	random_sounds = {},
	--[[ambient_sound = {
		spec = {
			name = "pmb_weather_rain_ambient",
		},
		params ={
			loop = true,
			gain = 1.7,  -- default
		}
	},--]]
	sky = {
		base_color = "#aaaaaa",
		type = "regular",
		--textures = {},
		clouds = true,
		sky_color = {
			indoors = "#000000",
		},
	}
})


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
	reach_min = 1500, --random interval of how far the weather zone goes
	reach_max = 1500,
	biomes = { "Test" },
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
	ambient_sound = {
		spec = {
			name = "",
		},
		params ={
			loop = true,
			gain = 1.0,  -- default
		}
	},
	sky = {
		base_color = "#aaaaaa",
		type = "regular",
		--textures = {},
		clouds = true,
		sky_color = {
			indoors = "#000000",
		},
	}
}
