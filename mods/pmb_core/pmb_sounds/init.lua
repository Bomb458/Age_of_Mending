

pmb_sounds = {}

local snd = pmb_sounds


function pmb_sounds.default()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.1},
    dig =       {name = "pmb_stone_step", gain = 0.1},
    dug =       {name = "pmb_stone_step", gain = 0.1},
    place =     {name = "pmb_stone_step", gain = 0.1},}
end
function pmb_sounds.default_stone()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end
function pmb_sounds.default_wood()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end
function pmb_sounds.default_glass()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end
function pmb_sounds.default_plant()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end
function pmb_sounds.default_soil()
  return {
    footstep =  {name = "pmb_stone_step", gain = 0.3},
    dig =       {name = "pmb_stone_dig", gain = 1},
    dug =       {name = "pmb_stone_dug", gain = 1},
    place =     {name = "pmb_stone_place", gain = 1},}
end