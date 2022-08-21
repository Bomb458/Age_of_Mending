

pmb_sounds_library = {}

local snd = pmb_sounds_library


function pmb_sounds_library.default()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.1},
    dig =       {name = "pmb_stone_step", gain = 0.1},
    dug =       {name = "pmb_stone_step", gain = 0.1},
    place =     {name = "pmb_stone_step", gain = 0.1},}
end
function pmb_sounds_library.default_stone()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end
function pmb_sounds_library.default_wood()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end