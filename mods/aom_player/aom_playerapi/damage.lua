
aom_playerapi.damage = {}

core.register_on_dieplayer(function(player, reason)
    player:get_meta():set_string("dead", "true")
end)
core.register_on_respawnplayer(function(player)
    player:get_meta():set_string("dead", "")
end)
