
pmb_muskets.active_players = {}
local active_players = pmb_muskets.active_players
pmb_muskets.reloader = {}

function pmb_muskets.register_musket_reloader(param)
    param.time = param.time or 3
    pmb_muskets.reloader[param.name] = param
end

function pmb_muskets.start_reload(player)
    active_players[player] = true
end

function pmb_muskets.reload_musket(itemstack, dtime, player)
    local reloader = pmb_muskets.reloader[itemstack:get_name()]
    local wear_take = math.round((65536 / reloader.time) * dtime)
    local wear = itemstack:get_wear()
    wear = math.max(wear - wear_take, 0)
    if wear <= 0 then
        if reloader.loaded ~= nil then
            itemstack:set_name(reloader.loaded)
        end
        if reloader.on_load then reloader.on_load(itemstack, player) end
    end
    if reloader.on_step then reloader.on_step(itemstack, dtime, player) end
    itemstack:set_wear(wear)
    return itemstack
end

function pmb_muskets.reload_muskets_in_inventory(player, dtime)
    local found_musket = false
    local inv = player:get_inventory()
    for i = 1, inv:get_size("main") do
        local stack = inv:get_stack("main", i)
        local name = stack:get_name()
        if pmb_muskets.reloader[name]
        and stack:get_wear() > 0 then
            stack = pmb_muskets.reload_musket(stack, dtime, player)
            inv:set_stack("main", i, stack)
            found_musket = true
        end
    end
    -- minetest.log("reloading musket")
    return found_musket
end

function pmb_muskets.on_step(dtime)
    for player, n in pairs(active_players) do
        if not pmb_muskets.reload_muskets_in_inventory(player, dtime) then
            active_players[player] = nil
        end
    end
end

minetest.register_globalstep(pmb_muskets.on_step)

minetest.register_on_joinplayer(function(player, last_login)
    pmb_muskets.start_reload(player)
end)
