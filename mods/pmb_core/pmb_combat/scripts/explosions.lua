

local function sqdist(p, l)
    return (
        (p.x - l.x) * (p.x - l.x) +
        (p.y - l.y) * (p.y - l.y) +
        (p.z - l.z) * (p.z - l.z)
    )
end

pmb_combat.explosions = {}

function pmb_combat.explosions.explode(pos, def)
    def.radius = def.radius or 3
    local particles = def.particles

    local minp = vector.offset(pos, -def.radius, -def.radius, -def.radius)
    local maxp = vector.offset(pos,  def.radius,  def.radius,  def.radius)


    for z = minp.z, maxp.z do
    for y = minp.y, maxp.y do
    for x = minp.x, maxp.x do
    repeat
        local p = vector.new(x, y, z)
        local d = vector.distance(p, pos)
        if d > def.radius then break end

        local node = minetest.get_node(p)

        if minetest.get_item_group(node.name, "blast_resistance") > def.radius - d then break end

        local ndef = minetest.registered_nodes[node.name] or {}
        if ndef._pmb_on_explode then
            ndef._pmb_on_explode(p)
        end

        if def.no_drops then
            minetest.set_node(p, {name="air"})
            pmb_node_update.update_node(p, "dig", nil, 15, nil, {}, nil)
        else
            minetest.dig_node(p)
        end

        if particles then
            for i, particledef in pairs(particles) do
                minetest.add_particlespawner(particles)
            end
        end
    until true
    end
    end
    end

    if def.damage_groups then
        for i, obj in ipairs(minetest.get_objects_inside_radius(pos, def.radius)) do
            obj:punch(def.owner or obj, 1, {
                damage_groups = def.damage_groups,
            }, vector.direction(pos, obj:get_pos()))
        end
    end
end

