--data.lua
require("prototypes.crafting_categories")
require("prototypes.items")
require("prototypes.entities")
require("prototypes.recipes")
require("prototypes.technologies")


-- consider if this can be put in technology section
if settings.startup["core-drill-mining-research"].value then
	-- additionally, endless mining productivity (4+) will add to all core drilling recipe a 5% boost
	local mining_tech = data.raw["technology"]["mining-productivity-3"]
	local affected_core_drilling_tech = {"drill-producing-recipe-everything", "drill-producing-recipe-nauvis", "drill-producing-recipe-fulgora", "drill-producing-recipe-gleba", "drill-producing-recipe-vulcanus", "drill-producing-recipe-aquilo"}
	for _, tech in ipairs(affected_core_drilling_tech) do 
		table.insert(mining_tech.effects, {type = "change-recipe-productivity", recipe = tech, change = 0.05})
	end
end
