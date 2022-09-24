
pmb_damage.weapon = {}

function pmb_damage.get_weapon_default(name)
    return {
        name = name,
        knockback = 1,
        damage_groups = {},
        on_damage = function(self, puncher, time_from_last_punch, tool_capabilities, dir, damage) return false end,
    }
end

function pmb_damage.get_damage_group(name, group)
    if pmb_damage.weapon[name] then
        return pmb_damage.weapon[name].damage_groups[group] or 0
    end
    return 0
end

function pmb_damage.register_weapon(param)
    pmb_damage.weapon[param.name] = param
end

