local icons = require("prototypes.automated_icons")

local test_item_graphic = settings.startup["test-item-graphic"].value

data:extend({ 
  {
    type = "item",
    name = "test-item-graphic",
    icon = icons[test_item_graphic],
	icon_size = 64,
    name = "test-item-graphic",
	subgroup = "production-machine",
	order = "a[items]-b[test-item-graphic]",
    place_result = "test-item-graphic",
    stack_size = 20,
	default_import_location = mods["space-age"] and "nauvis" or nil,
	weight = 1000*kg
  },
})
