

function pmb_damage.damage(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
end

minetest.register_on_punchplayer(function(player, puncher, time_from_last_punch, tool_capabilities, dir, damage)
    pmb_damage.damage(player, puncher, time_from_last_punch, tool_capabilities, dir, damage)
end)
