
pmb_cooking.recipes = {}


function pmb_cooking.register_cooking(recipe)
  if not pmb_cooking.recipes[recipe.raw] then
    pmb_cooking.recipes[recipe.raw] = {}
  end
  if type(recipe.groups) ~= "table" then
    recipe.groups = {[0] = recipe.groups}
  end

  for i, group in pairs(recipe.groups) do
    pmb_cooking.recipes[recipe.raw][group] = {}
    local r = pmb_cooking.recipes[recipe.raw][group]

    r.cooked = recipe.cooked
    r.raw = recipe.raw
    r.count = recipe.count or 1
  end
end

pmb_cooking.register_cooking({
  raw = "pmb_wood:oak_log",
  cooked = "pmb_wood:ash_log", -- hah, get it? ash.
  count = 1,
  groups = {"cooker_boil", "cooker_roast"},
})
pmb_cooking.register_cooking({
  raw = "pmb_wood:ash_log",
  cooked = "pmb_wood:oak_log", -- and you can uncook it too
  count = 1,
  groups = {"cooker_boil"},
})

function pmb_cooking.get_recipe(name, group)
  if pmb_cooking.recipes[name] then
    return pmb_cooking.recipes[name][group]
  else
    return nil
  end
end

function pmb_cooking.cook(itemstack, group)
  local recipe = pmb_cooking.get_recipe(itemstack:get_name(), group)
  if not recipe then return itemstack end
  local stack = (itemstack)
  stack:set_name(recipe.cooked)
  stack:set_count(stack:get_count() * recipe.count)
  return stack
end
