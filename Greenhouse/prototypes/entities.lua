-- placeholder visual: biochamber deepcopy until the Hurricane46 greenhouse set is wired in
local greenhouse = table.deepcopy(data.raw["assembling-machine"]["biochamber"])
greenhouse.name = "greenhouse"
greenhouse.icon = "__space-age__/graphics/icons/agricultural-tower.png"
greenhouse.icon_size = 64
greenhouse.minable = {mining_time = 0.5, result = "greenhouse"}
greenhouse.fast_replaceable_group = "greenhouse"
greenhouse.next_upgrade = nil
greenhouse.max_health = 400
greenhouse.energy_usage = "300kW"
greenhouse.crafting_speed = 1
greenhouse.crafting_categories = {"greenhouse-crafting"}
greenhouse.module_slots = nil
greenhouse.allowed_effects = {}
greenhouse.surface_conditions = nil
greenhouse.energy_source =
{
	type = "electric",
	usage_priority = "secondary-input",
	emissions_per_minute = {pollution = 25}
}
greenhouse.fluid_boxes =
{
	{
		production_type = "input",
		filter = "water",
		pipe_covers = pipecoverspictures(),
		volume = 1000,
		pipe_connections = {{direction = defines.direction.north, position = {0, -2.5}}}
	}
}
data:extend({greenhouse})
