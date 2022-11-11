local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


local function on_load(itemstack, user)
    minetest.sound_play(("pmb_muskets_pistol_cocked"), {
        gain = 0.15,
        pos = user:get_pos(),
        object = user,
        pitch = (math.random()*0.1) + 0.90
    })
end

local function use_musket(itemstack, user)
    if not user:is_player() then return itemstack end

    pmb_muskets.start_reload(user)

    if itemstack:get_wear() > 0 then
        minetest.sound_play(("pmb_muskets_pistol_empty"), {
            gain = 1.5,
            pos = user:get_pos(),
            object = user,
            pitch = (math.random()*0.1) + 0.90
        })
        return itemstack
    end

    itemstack:set_name("pmb_muskets:pistol")
    itemstack:set_wear(65536 - 1)

    local dir = user:get_look_dir()
    if true then
        local d = 0.04
        dir = vector.offset(dir, (math.random()*d)-(d/2), (math.random()*d)-(d/2), (math.random()*d)-(d/2))
    end
    local pos = user:get_pos()
    -- local ct = player_info.get(user)
    -- if ct and ct.ctrl.sneak then return itemstack end

    pos = vector.offset(pos, 0, 1.5, 0)
    -- pos = vector.add(pos, dir)
    local yawpos = minetest.yaw_to_dir(user:get_look_yaw() - math.pi * 1.2)
    yawpos = vector.add(pos, vector.multiply(yawpos, 0.2))
    local object = minetest.add_entity(yawpos, "pmb_muskets:musket_shot_ENTITY")
    local ent = object:get_luaentity()
    ent._shooter = user
    ent._damage = {fleshy = 8, cracky = 2, }
    ent._dir = dir
    ent._bullet_drop = -17
    -- ent._last_pos = pos
    minetest.sound_play(("pmb_muskets_pistol"), {
        gain = 1.5,
        pos = object:get_pos(),
        object = user,
        pitch = (math.random()*0.1) + 0.90
    })
    pmb_muskets.do_smoke_particles(yawpos, 30, dir, 6, 0.3)
    pmb_muskets.do_particles(yawpos, 10)
    local flashnode = minetest.get_node(yawpos)
    if flashnode.name == "air" then
        minetest.set_node(yawpos, {name="pmb_muskets:muzzleflash_node"})
    end
    return itemstack
end

minetest.register_tool("pmb_muskets:pistol", {
    description = pmb_util.desc(S("Pistol"), "blue"),
    _tt_long_desc = S("Flintlock pistol. Somewhat fast to reload and reasonably accurate."),
    _tt_how_to_use = S("Fire: [place node]").."\n"..S("Reload: 2-4s"),
    _tt_uses = "Infinite",
    inventory_image = "pmb_muskets_pistol_loaded.png",
    wield_image = "pmb_muskets_pistol.png^[transform3",
	wield_scale = {x=8.0/3,y=5.0/3,z=4.0},
    tool_capabilities = {
		damage_groups = { fleshy = 1 },
    },
    groups = { musket = 1 },
    on_secondary_use = use_musket,
    -- on_place = use_musket,
})
local on_fire = function(itemstack, player)
    local ct = player_info.get(player)
    if ct and not ct.ctrl.sneak then
        return use_musket(itemstack, player)
    end
end
minetest.register_tool("pmb_muskets:pistol_loaded", {
    description = pmb_util.desc(S("Pistol"), "blue"),
    _tt_long_desc = S("Flintlock pistol. Somewhat fast to reload and reasonably accurate."),
    _tt_how_to_use = S("Fire: [place node]").."\n"..S("Reload: 2-4s"),
    _tt_uses = "Infinite",
    inventory_image = "pmb_muskets_pistol.png",
    wield_image = "pmb_muskets_pistol_wield.png",
	wield_scale = {x=8.0,y=5.0,z=4.0},
    tool_capabilities = {
		damage_groups = { fleshy = 1 },
    },
    groups = { musket = 1 },
    -- on_use = use_musket,
    on_secondary_use = on_fire,
    on_place = on_fire,
})
if true then
    local m = "group:item_bronze_sheet"
    local g = "group:item_iron_sheet"
    local b = "group:item_iron_bar"
    minetest.register_craft({
        output = "pmb_muskets:pistol_loaded",
        recipe = {
        {b, b, b},
        {m, g,""},
        },
    })
    minetest.register_craft({
        output = "pmb_muskets:pistol_loaded",
        recipe = {
        {"pmb_muskets:pistol_loaded"},
        },
    })
end

pmb_muskets.register_musket_reloader({
    name = "pmb_muskets:pistol",
    time = 3,
    loaded = "pmb_muskets:pistol_loaded",
    on_load = on_load,
    on_step = nil,
    require_wield = true,
    sneak_boost = 1,
    sprint_boost = 0,
    auto_reload = true,
})

pmb_util.register_on_wield({
    name = "pmb_muskets:pistol_loaded",
    on_change_to_item = function(player) pmb_muskets.start_reload(player) end,
    on_change_from_item = function(player)
        player:set_fov(0, true, 0.3)
    end,
    on_step = function(player, dtime)
        local ct = player_info.get(player)
        if ct and ct.ctrl.sneak and ct.ctrl.place then
            player:set_fov(0.5, true, 0.2)
        elseif player:get_fov() == 0.5 then
            player:set_fov(0, true, 0.1)
            if ct.just_released.place then
                player:set_wielded_item(use_musket(player:get_wielded_item(), player))
            end
        end
    end,
})
