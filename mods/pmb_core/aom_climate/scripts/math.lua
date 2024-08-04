
function aom_climate.shortangledist(a0, a1)
    return ((((a1 - a0) % (math.pi*2)) + (math.pi*3)) % (math.pi*2)) - math.pi
end
