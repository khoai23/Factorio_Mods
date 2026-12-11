data:extend({
	{
		type = "technology",
		name = "greenhouse",
		icon = "__space-age__/graphics/icons/agricultural-tower.png",
		icon_size = 64,
		effects =
		{
			{type = "unlock-recipe", recipe = "greenhouse-bioflux"},
			{type = "unlock-recipe", recipe = "greenhouse-grow-wood"},
			{type = "unlock-recipe", recipe = "greenhouse-wood-to-stone"}
		},
		prerequisites = {"space-platform", "concrete"},
		unit =
		{
			count = 250,
			ingredients = {{"automation-science-pack", 1}, {"logistic-science-pack", 1}, {"chemical-science-pack", 1}},
			time = 30
		}
	}
})
