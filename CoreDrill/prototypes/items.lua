data:extend({ 
  {
    type = "item",
    name = "core-drill",
    icon = "__CoreDrill__/graphics/icons/core-extractor-icon.png",
	icon_size = 64, icon_mipmaps = 4,
	subgroup = "extraction-machine",
	--flags = {"goes-to-quickbar"},
	order = "a[items]-b[core-drill]",
    place_result = "core-drill",
    stack_size = 5,
	default_import_location = mods["space-age"] and "nauvis" or nil,
	weight = 1000*kg
  },
})
