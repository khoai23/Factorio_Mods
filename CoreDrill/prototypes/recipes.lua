-- ingredient. Only apply for base game atm
local base_drill_ingredient = {
	{type="item",  name="processing-unit", amount=200},
	{type="item",  name="concrete", amount=500},
	{type="item",  name="steel-plate", amount=1000},
	{type="item",  name="electric-engine-unit", amount=150}
}

-- adding the mining recipe and 
data:extend({
	{ 
		type = "recipe",
		name = "drill-producing-recipe",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/ancient-drill.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25}
		},
		results = {
			{type = "item",  name = "iron-ore", amount = 8, probability = 0.12 },
			{type = "item",  name = "copper-ore", amount = 8, probability = 0.12 },
			{type = "item",  name = "coal", amount = 4, probability = 0.12 },
			{type = "item",  name = "stone", amount = 8 },
			{type = "item",  name = "uranium-ore", amount = 8, probability = 0.08}			
		}
	},
	{
		type = "recipe",
		enabled = false,
		energy_required = 15,
		name = "core-drill",
		category = "crafting",
		group = "production",
		subgroup = "extraction-machine",
		order = "b[electric-mining-drill]",
		ingredients = base_drill_ingredient,
		results = {
			{
				type = "item", name = "core-drill", amount=1
			} 
		}
	}
})
