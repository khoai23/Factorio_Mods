-- recipe (1): wood -> bioflux on nauvis/gleba (pressure 1000 = nauvis, 2000 = gleba); engine backstop
-- recipe (2): grows wood on vulcanus/fulgora/aquilo/space; the surface set can't be expressed as ranges,
-- so per-surface selection & locking is done in control.lua on placement
-- recipe (3): wood -> stone for the surfaces without native stone (fulgora/aquilo/space), run in a chemical plant
local greenhouse_bioflux =
{
	type = "recipe",
	name = "greenhouse-bioflux",
	icon = "__space-age__/graphics/icons/bioflux.png",
	icon_size = 64,
	category = "greenhouse-crafting",
	subgroup = "agriculture-processes",
	order = "c[greenhouse]-a[bioflux]",
	hide_from_player_crafting = true,
	enabled = false,
	energy_required = 6,
	ingredients = {{type = "item", name = "wood", amount = 20}},
	results = {{type = "item", name = "bioflux", amount = 1}},
	surface_conditions =
	{
		{
			property = "pressure",
			min = 1000,
			max = 2000
		}
	}
}
local greenhouse_grow_wood =
{
	type = "recipe",
	name = "greenhouse-grow-wood",
	icon = "__base__/graphics/icons/wood.png",
	icon_size = 64,
	category = "greenhouse-crafting",
	subgroup = "agriculture-processes",
	order = "c[greenhouse]-b[grow-wood]",
	hide_from_player_crafting = true,
	enabled = false,
	energy_required = 10,
	ingredients =
	{
		{type = "item", name = "wood", amount = 4},
		{type = "item", name = "calcite", amount = 2},
		{type = "fluid", name = "water", amount = 50}
	},
	results = {{type = "item", name = "wood", amount = 8}},
	crafting_machine_tint =
	{
		primary = {r = 0.3, g = 0.8, b = 0.3, a = 1.000},
		secondary = {r = 0.6, g = 0.4, b = 0.2, a = 1.000},
		tertiary = {r = 0.4, g = 0.9, b = 0.4, a = 1.000}
	}
}
local greenhouse_wood_to_stone =
{
	type = "recipe",
	name = "greenhouse-wood-to-stone",
	icon = "__base__/graphics/icons/stone.png",
	icon_size = 64,
	category = "chemistry",
	subgroup = "resources",
	order = "z[wood-to-stone]",
	hide_from_player_crafting = true,
	enabled = false,
	energy_required = 10,
	ingredients =
	{
		{type = "item", name = "wood", amount = 10},
		{type = "item", name = "calcite", amount = 5}
	},
	results = {{type = "item", name = "stone", amount = 15}},
	surface_conditions =
	{
		{
			property = "pressure",
			min = 0,
			max = 800
		}
	}
}
data:extend({
	greenhouse_bioflux,
	greenhouse_grow_wood,
	greenhouse_wood_to_stone
})
