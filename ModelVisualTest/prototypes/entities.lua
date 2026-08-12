-- allow setting to influence the 

local pipecovers = pipecoverspictures()

local fluid_boxes = {
  {
    production_type = "input",  
    pipe_covers = pipecovers,
    volume = 1000,
    pipe_connections = 
      {
		{ direction = defines.direction.north, position = {-3, -4} }
      },    
  },
  {
    production_type = "input",  
    pipe_covers = pipecovers,
    volume = 1000,
    pipe_connections = 
      {
        { direction = defines.direction.south, position = {3, 4} }
      },    
  },
  {
    production_type = "output",  
    pipe_covers = pipecovers,
    volume = 200,
    pipe_connections = 
      {
        { direction = defines.direction.west, position = {-4, 3} }
      },    
  },
  {
    production_type = "output",  
    pipe_covers = pipecovers,
    volume = 200,
    pipe_connections = 
      {
        { direction = defines.direction.east, position = {4, -3} }
      },    
  }
}

local graphics = require("prototypes.automated_sets")

local test_item_graphic = settings.startup["test-item-graphic"].value

-- clone the assembling machine 2; upsize it into 9x9 to ensure there are spaces everywhere.
local test_item = table.deepcopy(data.raw["assembling-machine"]["assembling-machine-2"]);
test_item.name = "test-item-graphic"
test_item.graphics_set = graphics[test_item_graphic];
test_item.collision_box = {{-4.2, -4.2}, {4.2, 4.2}}
test_item.selection_box = {{-4.5, -4.5}, {4.5, 4.5}}
test_item.next_upgrade = nil
test_item.fluid_boxes = fluid_boxes
test_item.minable = {mining_time = 1.0, result = "test-item-graphic"}
-- allow casting everything at base game because why not?
test_item.crafting_categories = {"advanced-crafting", "crafting-with-fluid", "centrifuging", "chemistry", "organic-or-assembling"}

--default tint if unsupplied
test_item.recipe_not_set_tint = { 
	primary = {r = 0, g = 0.5, b =  0.5, a = 1}, -- teal-ish
	secondary = {r = 0.5, g =  0, b = 0, a = 1}, --red maroon
	tertiary = {r = 0, g =  0.5, b = 0, a = 1} --green
},

data:extend({test_item})