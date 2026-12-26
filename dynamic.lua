underch.dynamic = {}
underch.dynamic.ipc = {
    flooders = {},
    extenders = {}
}

underch.dynamic.all_sides = {
    {x=1, y=0, z=0},
    {x=-1, y=0, z=0},
    {x=0, y=1, z=0},
    {x=0, y=-1, z=0},
    {x=0, y=0, z=1},
    {x=0, y=0, z=-1}
}

underch.dynamic.all_corners = {
    {x=1, y=1, z=1},
    {x=-1, y=1, z=1},
    {x=1, y=-1, z=1},
    {x=-1, y=-1, z=1},
    {x=1, y=1, z=-1},
    {x=-1, y=1, z=-1},
    {x=1, y=-1, z=-1},
    {x=-1, y=-1, z=-1}
}

function underch.dynamic.register_extender(id, air, material, sides, chance)

	core.register_node("underch:dynamic_" .. id, {
		description = "Dynamic " .. id .. ", you hacker!, you",
		tiles = {"underch_structure.png"},
		groups = {not_in_creative_inventory = 1},
		drop = "",
	})

    underch.dynamic.ipc.extenders["underch:dynamic_" .. id] = {
        air = air,
        material = material,
        sides = sides,
        chance = chance,
    }
end

function underch.dynamic.register_flooder(id, air, material, sides, size, ores, tops)
	core.register_node("underch:dynamic_" .. id, {
		description = "Dynamic " .. id .. ", you hacker!, you",
		tiles = {"underch_structure.png"},
		groups = {not_in_creative_inventory = 1},
		drop = "",
	})

    underch.dynamic.ipc.flooders["underch:dynamic_" .. id] = {
        air = air,
        material = material,
        sides = sides,
        size = size,
        ores = ores,
        tops = tops
    }
end

core.register_on_mods_loaded(function()
    core.ipc_set("dynamic", underch.dynamic.ipc)
end)

underch.dynamic.register_extender("shinestone", "air", "underch:shinestone", 
	{{x=1, y=0, z=0},{x=-1, y=0, z=0},{x=0, y=-1, z=0},{x=0, y=0, z=-1},{x=0, y=0, z=1}},
	1/5)

underch.dynamic.register_extender("basalt", "air", "underch:basalt", 
	{{x=1, y=2, z=0},{x=-1, y=2, z=0},{x=0, y=2, z=1},{x=0, y=2, z=-1},
	{x=1, y=-2, z=0},{x=-1, y=-2, z=0},{x=0, y=-2, z=1},{x=0, y=-2, z=-1},
	{x=0, y=-1, z=0},{x=0, y=1, z=0},{x=0, y=-2, z=0},{x=0, y=2, z=0},
	{x=0, y=-1, z=0},{x=0, y=1, z=0},{x=0, y=-2, z=0},{x=0, y=2, z=0},
	{x=0, y=-1, z=0},{x=0, y=1, z=0},{x=0, y=-2, z=0},{x=0, y=2, z=0}},
	1/17)

underch.dynamic.register_flooder("basalt_cobble", "underch:peridotite", "underch:dynamic_basalt", underch.dynamic.all_sides, 30)

underch.dynamic.register_extender("obsidian", "underch:afualite", "default:obsidian", 
	{{x=1, y=-1, z=1},{x=-1, y=-1, z=1},{x=1, y=-1, z=-1},{x=-1, y=-1, z=-1}},
	7/24)

underch.dynamic.register_extender("underground_bush", "air", "underch:underground_bush", 
	{{x=1, y=0, z=0},{x=-1, y=0, z=0},{x=0, y=0, z=-1},{x=0, y=0, z=-1}
	,{x=0, y=1, z=0},{x=0, y=1, z=0},{x=0, y=1, z=0},{x=0, y=1, z=0}},
	1/10)

underch.dynamic.register_extender("lava_crack", "underch:omphyrite", "underch:lava_crack", underch.dynamic.all_corners, 1/7)
underch.dynamic.register_flooder("malachite", "underch:peridotite", "underch:malachite", underch.dynamic.all_sides, 30)
underch.dynamic.register_flooder("vindesite", "underch:afualite", "underch:vindesite", underch.dynamic.all_sides, 100)
underch.dynamic.register_flooder("dark_vindesite", "underch:afualite", "underch:dark_vindesite", underch.dynamic.all_sides, 100)

underch.dynamic.register_flooder("mossy_dirt", "underch:granite", "default:dirt", underch.dynamic.all_sides, 100,
	{{block="underch:mossy_dirt", chance=2/3}})
underch.dynamic.register_flooder("jungle", "underch:andesite", "default:dirt", underch.dynamic.all_sides, 100,
	{{block="underch:mossy_dirt", chance=2/3}}, {{block="underch:dynamic_underground_bush", chance=1/5}})
underch.dynamic.register_flooder("jungleg", "underch:gabbro", "default:dirt", underch.dynamic.all_sides, 100,
	{{block="underch:mossy_dirt", chance=2/3}}, {{block="underch:dynamic_underground_bush", chance=1/5}})
underch.dynamic.register_flooder("sticks", "underch:basalt", "default:dirt", underch.dynamic.all_sides, 100,
	{{block="underch:mossy_dirt", chance=2/3}}, {{block="underch:dead_bush", chance=1/9}})

underch.dynamic.register_flooder("fire", "underch:phonolite", "underch:fiery_dust", underch.dynamic.all_sides, 30,
	nil, {{block="fire:permanent_flame", chance=2/3}})
underch.dynamic.register_flooder("fs", "underch:schist", "underch:fiery_dust", underch.dynamic.all_sides, 30)
underch.dynamic.register_flooder("fo", "underch:omphyrite", "underch:fiery_dust", underch.dynamic.all_sides, 30)
underch.dynamic.register_flooder("fp", "underch:pegmatite", "underch:fiery_dust", underch.dynamic.all_sides, 30)
underch.dynamic.register_flooder("fa", "underch:andesite", "underch:fiery_dust", underch.dynamic.all_sides, 30)