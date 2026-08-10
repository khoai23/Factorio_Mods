-- Unlock recipe via radar tech
local vanilla_tech = data.raw.technology["radar"]
if vanilla_tech and vanilla_tech.effects then
    table.insert(vanilla_tech.effects, { type = "unlock-recipe", recipe = "radio-station" })
end

data:extend({
  -- Recipe
  {
    type = "recipe",
    name = "radio-station",
    energy_required = 5,
    enabled = false,
    ingredients = {
      { type = "item", name = "steel-plate", amount = 2 },
      { type = "item", name = "electronic-circuit", amount = 3 },
      { type = "item", name = "iron-gear-wheel", amount = 5 }
    },
    results = { { type = "item", name = "radio-station", amount = 1 } },
  },

  -- Item
  {
    type = "item",
    name = "radio-station",
    icon = "__RadioStation__/graphics/icons/radio-station.png",
    subgroup = "circuit-network",
    place_result = "radio-station",
    stack_size = 50
  },

  -- Entity (Radar-based)
  {
    type = "radar",
    name = "radio-station",
    icon = "__RadioStation__/graphics/icons/radio-station.png",
    flags = { "placeable-player", "player-creation" },
    minable = { mining_time = 0.1, result = "radio-station" },
    fast_replaceable_group = "radio-station",
    max_health = 150,
    corpse = "small-remnants",

    collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    -- Disable map reveal
    energy_per_sector = "1J",
    max_distance_of_sector_revealed = 0,
    max_distance_of_nearby_sector_revealed = 0,
    energy_per_nearby_scan = "1J",

    -- Power
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input"
    },
    energy_usage = "80kW",
	pictures =
	{
	  layers =
	  {
		{
		  filename = "__RadioStation__/graphics/buildings/radio-station/radio-station-hr-animation-1.png",
		  priority = "high",
		  size = {160, 290},
		  scale = 0.25,
		  shift = {0, -0.5},
		  apply_projection = false,
		  line_length = 8,
		  direction_count = 20,
		  animation_speed = 0.25
		},
		{
		  filename = "__RadioStation__/graphics/buildings/radio-station/radio-station-hr-emission-1.png",
		  priority = "high",
		  size = {160, 290},
		  scale = 0.25,
		  shift = {0, -0.5},
		  draw_as_glow = true,
		  blend_mode = "additive",
		  apply_projection = false,
		  line_length = 8,
		  direction_count = 20,
		  animation_speed = 0.25
		},
		{	
		  filename = "__RadioStation__/graphics/buildings/radio-station/radio-station-shadow.png",
		  priority = "high",
		  size = {400, 350},
		  scale = 0.25,
		  shift = {0, -0.5},
		  draw_as_shadow = true,
		  apply_projection = false,
		  line_length = 8,
		  direction_count = 20,
		  animation_speed = 0.25
		}
	  }
	},

    impact_category = "metal",

    working_sound =
    {
      sound = { filename = "__base__/sound/radar.ogg", volume = 0.8 },
      max_sounds_per_prototype = 3,
      use_doppler_shift = false
    },

    is_military_target = false,
    circuit_connector = {
      points = {
        wire = {green = {-12/32,0/32}, red = {-7/32,1/32}},
        shadow = {green = {-12/32,16/32}, red = {-7/32,17/32}}
      }
    },
    circuit_wire_max_distance = default_circuit_wire_max_distance,
    rotation_speed = 0.01
  }
})