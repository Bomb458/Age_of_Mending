

pmb_combat.attack = {}


--[[
{
    -- multipliers is applied to this, then the max is used to actually reduce HP.
    base_damage = {
        sharp = 5
    },
    -- applied at the very end of an attack after everything else
    multiplier = {
        _crit = 2,
        sharp = 1,
    }
}
]]

local pl = {}

local function check_player(player)
    if not pl[player] then pl[player] = {
        armor = {},
        armor_items = {},
    } end
end

function pmb_combat.attack.send_attack(attacker, victim_ent, atk)
    if (not attacker) or (not victim_ent) then return end

    local armor
    if minetest.is_player(victim_ent) then
        armor = pl[victim_ent].armor
    end
end



