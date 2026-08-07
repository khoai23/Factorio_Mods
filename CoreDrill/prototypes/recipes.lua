-- Craft ingredient. If in SA, this requires most planet unique materials up to aquilo. If not just basic stuff that makes vague sense.
local base_drill_ingredient = {
	{type="item",  name="processing-unit", amount=200},
	{type="item",  name="concrete", amount=500},
	{type="item",  name="steel-plate", amount=1000},
	{type="item",  name="electric-engine-unit", amount=150}
}

local sa_drill_ingredient = {
	{type="item",  name="quantum-processor", amount=40},
	{type="item",  name="refined-concrete", amount=1000},
	{type="item",  name="electric-engine-unit", amount=150},
	{type="item",  name="tungsten-plate", amount=150},
	{type="item",  name="superconductor", amount=100},
}
local core_drill_ingredient
if mods["space-age"] then 
	core_drill_ingredient = sa_drill_ingredient
else
	core_drill_ingredient = base_drill_ingredient
end

-- adding the mining recipe per each surface.
data:extend({
	{ -- everything-on-nauvis version + lava.
		type = "recipe",
		name = "drill-producing-recipe-everything",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/super_recipe.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25}
		},
		results = {
			{type = "item",  name = "uranium-ore", amount = 8, probability = 0.08},
			{type = "item",  name = "holmium-ore", amount = 8, probability = 0.08},
			{type = "item",  name = "carbon-fiber", amount = 4, probability = 0.08 },
			{type = "item",  name = "tungsten-ore", amount = 8, probability = 0.08},
			{type = "item",  name = "lithium", amount = 8, probability = 0.08},
			{type = "fluid", name = "lava", amount = 100},
		}
	},
	{ 
		type = "recipe",
		name = "drill-producing-recipe-nauvis",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/nauvis_recipe.png",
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
		name = "drill-producing-recipe-fulgora",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/fulgora_recipe.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25}
		},
		results = {
			{type = "item",  name = "scrap", amount = 4, probability = 0.24 },
			{type = "item",  name = "stone", amount = 8 },
			{type = "item",  name = "holmium-ore", amount = 8, probability = 0.08}			
		}
	},
	{ -- gleba don't really need this tbh; but can be interesting
		type = "recipe",
		name = "drill-producing-recipe-gleba",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/gleba_recipe.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25}
		},
		results = {
			{type = "item",  name = "coal", amount = 4, probability = 0.12 },
			{type = "item",  name = "stone", amount = 4, probability = 0.36 },
			{type = "item",  name = "wood", amount = 8 },
			{type = "item",  name = "carbon-fiber", amount = 4, probability = 0.08 },
		}
	},
	{ -- vulcanus recipes also use fluoroketone-cold as generic coolant
		type = "recipe",
		name = "drill-producing-recipe-vulcanus",
		hide_from_player_crafting = true,
		energy_required = 1,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/vulcanus_recipe.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25},
			{type = "fluid", name = "fluoroketone-cold", amount = 5},
		},
		results = {
			{type = "fluid", name = "fluoroketone-hot", amount = 5},
			{type = "fluid", name = "lava", amount = 100},
			{type = "item",  name = "tungsten-ore", amount = 8, probability = 0.08}
		}
	},
	{ -- aquilo should be very easily clogged with ice & slightly slower
		type = "recipe",
		name = "drill-producing-recipe-aquilo",
		hide_from_player_crafting = true,
		energy_required = 1.25,
		category = "drill-crafting-category",
		subgroup = "raw-material",
		icon = "__CoreDrill__/graphics/icons/aquilo_recipe.png",
		icon_size = 64,
		ingredients = {
			{type = "fluid", name = "lubricant", amount = 25}
		},
		results = {
			{type = "fluid", name = "lithium-brine", amount = 50, probability = 0.08},
			{type = "item",  name = "lithium", amount = 8, probability = 0.08},
			{type = "item",  name = "ice", amount = 8}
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
