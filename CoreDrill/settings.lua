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
    }
})