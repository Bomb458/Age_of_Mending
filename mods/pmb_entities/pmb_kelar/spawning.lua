

if pmb_mob_spawn then
    pmb_mob_spawn.register_mob({
        name = "pmb_kelar:kelar",
        groups = {"hostile", "pmb_kelar"},
        biomes = {},
        on_spawn = function(self, pos) end,
        can_spawn = function(pos)
            if pmb_mob_spawn.has_head_room(pos, 2)
            and pmb_mob_spawn.has_light(pos, 0, 7) then
                if pmb_entity_api.has_mobs_in_radius(pos, 40, {"pmb_kelar:kelar"}, 0, 5) then
                    return true
                elseif pmb_entity_api.has_mobs_in_radius(pos, 10, {"pmb_elementals:stone"}, 1, 999) then
                    return true
                end
            end
            return false
        end,
        can_despawn = function(self)
            local pos = self.object:get_pos()
            if not pos then
                return true
            end
            return true
        end,
    })
    pmb_mob_spawn.cap.pmb_kelar.max = 30
end