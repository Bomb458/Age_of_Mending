
local builtin_item = minetest.registered_entities["__builtin:item"]

local new_item_ent = {
	set_item = function(self, item_name)
		builtin_item.set_item(self, item_name)

		local stack = ItemStack(item_name)
		local def = minetest.registered_items[stack:get_name()]
        if def._override_item_entity then
            minetest.log(dump(self.object:get_properties()))
            local ov = def._override_item_entity
            self.object:set_properties(def._override_item_entity)
        end
	end,
    on_step = function(self, dtime, ...)
		builtin_item.on_step(self, dtime, ...)
		local stack = ItemStack(self.itemstring)
		local def = minetest.registered_items[stack:get_name()]
    end,
}

setmetatable(new_item_ent, { __index = builtin_item })
minetest.register_entity(":__builtin:item", new_item_ent)
