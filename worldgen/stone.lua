underch.stone = {}
underch.stone.defs = {}
local stone = core.ipc_get("stone")

--get all the CID's

for id, data in pairs(stone.defs) do
    underch.stone.defs[id] = {}

    --ores
    underch.stone.defs[id].ores = {}
    for normal_ore, underch_ore in pairs(data.ores) do
        local n_cid = core.get_content_id(normal_ore)
        local u_cid = core.get_content_id(underch_ore)
        underch.stone.defs[id].ores[n_cid] = u_cid
    end

    --stone and cobble
	underch.stone.defs[id].base = core.get_content_id(data.base)
	underch.stone.defs[id].cobble = core.get_content_id(data.cobble)

    --mossy
	underch.stone.defs[id].mossy = core.get_content_id(data.mossy)
	underch.stone.defs[id].mossy_variant = data.mossy_variant

    --stairs
    underch.stone.defs[id].stair = data.stair and core.get_content_id(data.stair)

    
end