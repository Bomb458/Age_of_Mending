local mod_name = minetest.get_current_modname()
local mod_path = minetest.get_modpath(mod_name)
local S = minetest.get_translator(mod_name)


pmb_food = {}

local function default_soundspec() return {
    name = "pmb_food_munch",
    gain = 0.8,
    max_hear_distance = 100,
    pitch = (math.random()*0.1) + 0.90
}
end

function pmb_food.eat(effects, leftover, soundspec)
    return function(itemstack, user, pointed_thing)
        local name = user:get_player_name()
        for effect, duration in pairs(effects) do
            pmb_statusfx.apply_status(user, effect, duration, {})
        end
        if not minetest.is_creative_enabled(name) then
            itemstack:take_item(1)
            if leftover then
                leftover = ItemStack(leftover)
                leftover = user:get_inventory():add_item("main", leftover)
            end
            if leftover then
                minetest.add_item(user:get_pos(), leftover)
            end
        end
        if not soundspec then soundspec = default_soundspec() end
        soundspec.object = user
        minetest.sound_play(soundspec.name, soundspec)
        return itemstack
    end
end

