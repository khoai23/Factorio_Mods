-- shared unlock section -> landfill & coal recipe is available after landfill & coal-liquefaction in particular 
-- should be in technologies.lua instead.

-- simple helper to insert recipes into techs.
local function insert_recipe_unlock_to_tech(recipe_name, tech_name)
	local tech = data.raw["technology"][tech_name]
	table.insert(tech.effects, {type = "unlock-recipe", recipe = recipe_name})
end

insert_recipe_unlock_to_tech("pyrolysis-recipe", "coal-liquefaction")
insert_recipe_unlock_to_tech("wood-landfill", "landfill")


if mods["space-age"] then 
	--insert all space-age recipe to relevant tech. see recipes.lua for all current variant.
	insert_recipe_unlock_to_tech("wood-rotting", "tree-seeding")
	insert_recipe_unlock_to_tech("fish-to-bioflux", "fish-breeding")
	insert_recipe_unlock_to_tech("direct-holmium-plate", "cryogenic-plant")
	insert_recipe_unlock_to_tech("engine-unit-from-molten-iron", "foundry")
	insert_recipe_unlock_to_tech("rail-from-molten-iron", "foundry")
	insert_recipe_unlock_to_tech("refined-concrete-from-molten-iron", "foundry")
	insert_recipe_unlock_to_tech("stone-asteroid-crushing", "asteroid-reprocessing")
	insert_recipe_unlock_to_tech("water-boiling", "calcite-processing") -- doesn't make much sense; but this is where the steam condensation is.
end