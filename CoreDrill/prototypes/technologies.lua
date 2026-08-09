-- TODO should use planetary researches instead in SA.
local unit = {
    count = 500,
    ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1}
    },
    time = 30
}

local prerequisites 
if mods["space-age"] then 
	prerequisites = {"quantum-processor"}
else
	prerequisites = {"electric-engine"}
end

data:extend({
    {
        type = "technology",
        name = "cd-core-drill",
        prerequisites = prerequisites,
        icon_size = 256,
        icon = "__CoreDrill__/graphics/technology/core-extractor-icon-big.png",
        effects = {{type = "unlock-recipe", recipe = "core-drill"}},
        unit = unit,
        order = "c-a"
    },
})