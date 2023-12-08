

pmb_wield.playerdata = {}

--[[
pl[player_ref] -->
    last_list,
    last_index,
    last_stack,
]]
local pl = {}

-- [1] on_select, [2] on_deselect, [3] on_step
local registers = {
    {}, {}, {},
}

-- call all registered funcs for this event
local function on_select(stack, player)
    local ret = ItemStack(stack)
    for i, func in ipairs(registers[1]) do
        ret = func(stack, player) or ret
    end
    return ret
end
-- call all registered funcs for this event
local function on_deselect(stack, player)
    local ret = ItemStack(stack)
    for i, func in ipairs(registers[2]) do
        ret = func(stack, player) or ret
    end
    return ret
end
-- call all registered funcs for this event
local function on_step(stack, player, dtime)
    local ret = ItemStack(stack)
    for i, func in ipairs(registers[3]) do
        ret = func(stack, player) or ret
    end
    return ret
end



-- function(stack, player) ==> nil | itemstack
function pmb_wield.on_select(func)
    registers[1][#registers[1]+1] = func
end
-- functionct(stack, player) ==> nil | itemstack
function pmb_wield.on_deselect(func)
    registers[2][#registers[1]+1] = func
end
-- function(stack, player, dtime) ==> nil | itemstack
function pmb_wield.on_step(func)
    registers[3][#registers[1]+1] = func
end

-- make sure not nil, return if was nil (new player seen)
local function check_player(player)
    if not pl[player] then
        pl[player] = {}
        return true
    end
    return false
end

-- runs through checks and callbacks and sets stacks if the callbacks return any
local function player_tick(player, dtime)
    local first_tick_for_player = check_player(player)

    local pi = pl[player]
    local inv = player:get_inventory()

    local w = {}
    w.stack = player:get_wielded_item()

    local f
    if not first_tick_for_player and pi.last_index then
        f = {
            stack = inv:get_stack(pi.last_list, pi.last_index)
        }
    end

    -- if wield changed, or is first time ticked
    if (not f) or not w.stack:equals(f.stack) then w.changed = true end

    w.def = w.stack:get_definition()

    -- if the wield item has changed, run through the on deselect and select funcs
    if w.changed then
        local ret
        if f then
            f.def = f.stack:get_definition()
            -- on deselect
            ret = on_deselect(ItemStack(f.stack), player)
            ret = (f.def.on_deselect and f.def.on_deselect(ItemStack(ret or w.stack), player))
            if (ret ~= nil) and not ret:equals(w.stack) then
                f.stack_changed = true -- later, only set if there's a change
                w.stack = ItemStack(ret)
            end
        end

        -- on select
        ret = on_select(ItemStack(w.stack), player)
        ret = (w.def.on_select and w.def.on_select(ItemStack(ret or w.stack), player))
        if (ret ~= nil) and not ret:equals(w.stack) then
            w.stack_changed = true -- later, only set if there's a change
            w.stack = ItemStack(ret)
        end
    end


    if w.def.on_step then
        local ret = on_step(ItemStack(w.stack), player, dtime)
        ret = w.def.on_step(ItemStack(ret or w.stack), player, dtime)
        if (ret ~= nil) and not w.stack:equals(ret) then
            w.stack_changed = true -- later, only set if there's a change
            w.stack = ItemStack(ret)
        end
    end


    -- only set any changes if changes were made
    if w.stack_changed then
        inv:set_stack(player:get_wield_list(), player:get_wield_index(), w.stack)
        minetest.log("set stack")
    end
    if f and f.stack_changed then
        inv:set_stack(pi.last_list, pi.last_index, f.stack)
        minetest.log("set from stack")
    end
    pi.last_list = player:get_wield_list()
    pi.last_index = player:get_wield_index()
    pi.last_stack = w.stack
end

minetest.register_globalstep(function(dtime)
    for i, player in ipairs(minetest.get_connected_players()) do
        player_tick(player, dtime)
    end
end)


