


if pmb_mob_spawn then
    pmb_mob_spawn.cap.pmb_stone_elemental = {max=2, cur=0}
    pmb_mob_spawn.register_mob({
        name = "pmb_elementals:stone",
        groups = {"hostile", "pmb_stone_elemental"},
        biomes = {},
        on_spawn = function(self, pos) end,
        can_spawn = function(pos)
            if pmb_mob_spawn.has_head_room(pos, 4)
            and pmb_mob_spawn.has_light(pos, 7, 13) then
                return true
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
end

