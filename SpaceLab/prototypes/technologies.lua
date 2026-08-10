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
	prerequisites = {"utility-science-pack"}
end

data:extend({
    {
        type = "technology",
        name = "space-lab",
        prerequisites = prerequisites,
        icon_size = 640,
        icon = "__SpaceLab__/graphics/icons/quantum-stabilizer-icon-big.png",
        effects = {{type = "unlock-recipe", recipe = "space-lab"}},
        unit = unit,
        order = "c-a"
    }
})
