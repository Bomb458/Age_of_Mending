
pmb_cooking.recipes = {}


function pmb_cooking.register_cooking(recipe)
  if not pmb_cooking.recipes[recipe.raw] then
    pmb_cooking.recipes[recipe.raw] = {}
  end

  pmb_cooking.recipes[recipe.raw][recipe.group] = {}
  local r = pmb_cooking.recipes[recipe.raw][recipe.group]

  r.cooked = recipe.cooked
  r.raw = recipe.raw
  r.count = recipe.count or 1
end

pmb_cooking.register_cooking({
  raw = "pmb_wood:oak_log",
  cooked = "pmb_wood:ash_log", -- hah, get it? ash.
  count = 1,
  group = "cooker_boil",
})
pmb_cooking.register_cooking({
  raw = "pmb_wood:ash_log",
  cooked = "pmb_wood:oak_log", -- and you can uncook it too
  count = 1,
  group = "cooker_boil",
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
  itemstack:set_name(recipe.cooked)
  itemstack:set_count(itemstack:get_count() * recipe.count)
  return itemstack
end
