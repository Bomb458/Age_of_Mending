


function pmb_entity_api.do_drops(self)
    if not self._drop then return nil end
    local pos = self.object:get_pos()
    if not pos then return nil end
    local drops = self._drop.items
    local max = self._drop.max_items
    local c = 0 -- counter for items
    for _, drop in pairs(drops) do
        if drop.chance == 1 or math.random(1, drop.rarity) == 1 then
            for i, item in pairs(drop.items) do
                minetest.add_item(pos, ItemStack(item))
                c = c + 1
                if c >= max then
                    return true
                end
            end
        end
    end
end
