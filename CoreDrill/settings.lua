data:extend({
    {
        type = "string-setting",
        name = "core-drill-super-recipe",
        setting_type = "startup",
		default_value = "no",
		allowed_values = {"no", "nauvis-only", "all"}
    },
	{
        type = "int-setting",
        name = "core-drill-per-surface",
        setting_type = "startup",
		default_value = 1,
		minimum_value = 0, -- 0 = unlimited
    },
	{
        type = "int-setting",
        name = "core-drill-module-slot",
        setting_type = "startup",
		default_value = 2,
		minimum_value = 0,
		maximum_value = 8
    },
	{
        type = "bool-setting",
        name = "core-drill-mining-research",
        setting_type = "startup",
		default_value = true
    },
	{
        type = "bool-setting",
        name = "core-drill-frozen-graphic",
        setting_type = "startup",
		default_value = false
    }
})