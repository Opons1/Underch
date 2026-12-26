
underch.dynamic = {}

underch.dynamic.all_sides = {
    {x = 1, y = 0, z = 0},
    {x = -1, y = 0, z = 0},
    {x = 0, y = 1, z = 0},
    {x = 0, y = -1, z = 0},
    {x = 0, y = 0, z = 1},
    {x = 0, y = 0, z = -1}
}

underch.dynamic.all_corners = {
    {x = 1, y = 1, z = 1},
    {x = -1, y = 1, z = 1},
    {x = 1, y = -1, z = 1},
    {x = -1, y = -1, z = 1},
    {x = 1, y = 1, z = -1},
    {x = -1, y = 1, z = -1},
    {x = 1, y = -1, z = -1},
    {x = -1, y = -1, z = -1}
}

local dynamic = core.ipc_get("dynamic")

underch.dynamic.flooders = {}
underch.dynamic.extenders = {}

local air_cid = core.get_content_id("air")

for name, def in pairs(dynamic.flooders) do
    local cid = core.get_content_id(name)

    local ores = nil
    if def.ores then
        ores = {}

        for i, ore in ipairs(def.ores) do
            ores[i] = {
                block = core.get_content_id(ore.block),
                chance = ore.chance
            }
        end
    end

    local tops = nil
    if def.tops then
        tops = {}

        for i, top in ipairs(def.tops) do
            tops[i] = {
                block = core.get_content_id(top.block),
                chance = top.chance
            }
        end
    end

    underch.dynamic.flooders[cid] = {
        air = core.get_content_id(def.air),
        material = core.get_content_id(def.material),
        sides = def.sides,
        size = def.size,
        ores = ores,
        tops = tops
    }
end

for name, def in pairs(dynamic.extenders) do
    local cid = core.get_content_id(name)

    underch.dynamic.extenders[cid] = {
        air = core.get_content_id(def.air),
        material = core.get_content_id(def.material),
        sides = def.sides,
        chance = def.chance
    }
end

local function inside_area(x, y, z, area)
    return x >= area.MinEdge.x and x <= area.MaxEdge.x
       and y >= area.MinEdge.y and y <= area.MaxEdge.y
       and z >= area.MinEdge.z and z <= area.MaxEdge.z
end

local function check_dynamic(cid, pos, queue)
    if underch.dynamic.extenders[cid] or underch.dynamic.flooders[cid] then
        queue[#queue + 1] = {
            pos = pos,
            cid = cid
        }
    end
end

local function extend_add_pos(p, def, data, area, positions, queue)
    if not inside_area(p.x, p.y, p.z, area) then
        return
    end

    local vi = area:index(p.x, p.y, p.z)

    if data[vi] == def.air and math.random() < def.chance then
        data[vi] = def.material
        positions[#positions + 1] = p
        check_dynamic(data[vi], p, queue)
    end
end

local function flood_add_pos(p, def, data, area, positions, state, queue)
    if not inside_area(p.x, p.y, p.z, area) then
        return
    end

    local vi = area:index(p.x, p.y, p.z)

    if data[vi] ~= def.air then
        return
    end

    if math.random() >= def.size / state.blocks then
        return
    end

    data[vi] = def.material

    positions[#positions + 1] = p
    state.blocks = state.blocks + 1

    check_dynamic(data[vi], p, queue)

    if def.ores then
        for _, ore in ipairs(def.ores) do
            if math.random() < ore.chance then
                data[vi] = ore.block
                break
            end
        end
    end

    if def.tops and p.y < area.MaxEdge.y then
        local above = {
            x = p.x,
            y = p.y + 1,
            z = p.z
        }

        local above_vi = area:index(above.x, above.y, above.z)

        if data[above_vi] == air_cid then
            for _, top in ipairs(def.tops) do
                if math.random() < top.chance then
                    data[above_vi] = top.block
                    check_dynamic(data[above_vi], above, queue)
                    break
                end
            end
        end
    end
end

function underch.dynamic.extend_me(pos, def, data, area, queue)
    local positions = {pos}
    local i = 1

    data[area:index(pos.x, pos.y, pos.z)] = def.material

    while i <= #positions do
        local p = positions[i]
        i = i + 1

        for _, side in ipairs(def.sides) do
            extend_add_pos({
                x = p.x + side.x,
                y = p.y + side.y,
                z = p.z + side.z
            }, def, data, area, positions, queue)
        end
    end
end

function underch.dynamic.flood_me(pos, def, data, area, state, queue)
    local positions = {}
    local i = 1

    for _, side in ipairs(def.sides) do
        flood_add_pos({
            x = pos.x + side.x,
            y = pos.y + side.y,
            z = pos.z + side.z
        }, def, data, area, positions, state, queue)
    end

    while i <= #positions do
        local p = positions[i]
        i = i + 1

        for _, side in ipairs(def.sides) do
            flood_add_pos({
                x = p.x + side.x,
                y = p.y + side.y,
                z = p.z + side.z
            }, def, data, area, positions, state, queue)
        end
    end

    data[area:index(pos.x, pos.y, pos.z)] = def.material
end

function underch.dynamic.process(pos, data, area)
    local queue = {
        {
            pos = pos,
            cid = data[area:index(pos.x, pos.y, pos.z)]
        }
    }

    local i = 1

    while i <= #queue do
        local job = queue[i]
        i = i + 1

        local def = underch.dynamic.extenders[job.cid]

        if def then
            underch.dynamic.extend_me(job.pos, def, data, area, queue)
        else
            def = underch.dynamic.flooders[job.cid]

            if def then
                underch.dynamic.flood_me(
                    job.pos,
                    def,
                    data,
                    area,
                    {blocks = 1},
                    queue
                )
            end
        end
    end
end