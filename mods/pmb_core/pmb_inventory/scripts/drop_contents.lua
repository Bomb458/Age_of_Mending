

function pmb_inventory.drop_contents(pos)
  local meta = minetest.get_meta(pos)
  local inv = meta:get_inventory()
  local inv_lists = inv:get_lists()
  local items = {}
  for list_name, list in pairs(inv_lists) do
    if not inv:is_empty(list_name) then
      for i=0, inv:get_size(list_name) do
        local stack = inv:get_stack(list_name, i)
        minetest.add_item(pos, stack)
        inv:remove_item(list_name, stack)
      end
    end
  end
end
