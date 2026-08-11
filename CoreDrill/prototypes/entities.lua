local drill_pipecovers = pipecoverspictures()

local drill_fluid_boxes = { -- input & output are different; not too big of a deal as we are trying to force 1-per-surface anyway
  {
    production_type = "input",  
    pipe_covers = drill_pipecovers,
    volume = 1000,
    pipe_connections = 
      {
		{ direction = defines.direction.west, position = {-5, -3} }
      },    
  },
  {
    production_type = "input",  
    pipe_covers = drill_pipecovers,
    volume = 1000,
    pipe_connections = 
      {
        { direction = defines.direction.east, position = {5, 3} }
      },    
  },
  {
    production_type = "output",  
    pipe_covers = drill_pipecovers,
    volume = 200,
    pipe_connections = 
      {
        { direction = defines.direction.west, position = {-5, 3} }
      },    
  },
  {
    production_type = "output",  
    pipe_covers = drill_pipecovers,
    volume = 200,
    pipe_connections = 
      {
        { direction = defines.direction.east, position = {5, -3} }
      },    
  }
}

local animation_speed = 1.05

local core_drill = {
    type = "assembling-machine",
    name = "core-drill",
    icon = "__CoreDrill__/graphics/icons/core-extractor-icon.png",
    icon_size = 64,
    flags = {"placeable-neutral", "placeable-player", "player-creation", "hide-alt-info"},
    minable = {
		mining_time = 0.5, 
		result = "core-drill"
	},
    max_health = 150,
    corpse = "big-remnants",
    dying_explosion = "nuke-explosion",
    resistances = {
      {
        type = "fire",
        percent = 70
      }
    },
    fluid_boxes = drill_fluid_boxes,
	match_animation_speed_to_activity = false,
    graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__CoreDrill__/graphics/entity/core-extractor-hr-shadow.png",
                        priority = "high",
                        width = 1400,
                        height = 1400,
                        frame_count = 1,
                        repeat_count = 120,
                        animation_speed = animation_speed,
                        draw_as_shadow = true,
                        scale = 0.5
                    },
                    {
						priority = "high",
						width = 704,
						height = 704,
						frame_count = 120,
						animation_speed = animation_speed,
						scale = 0.5,
						blend_mode = "normal",
						stripes = {
							{
								filename = "__CoreDrill__/graphics/entity/core-extractor-hr-animation-1.png",
								width_in_frames = 8,
								height_in_frames = 8,
							},
							{
								filename = "__CoreDrill__/graphics/entity/core-extractor-hr-animation-2.png",
								width_in_frames = 8,
								height_in_frames = 8,
							},
						}
					},
                },
            },
            working_visualisations = {
                {	
					--render_layer = "cargo-hatch",
					secondary_draw_order = 127,
                    fadeout = true,
                    sync_fadeout = true,
                    always_draw = true,
                    animation = {
                        layers = {
                            {
                                priority = "high",
                                width = 704,
                                height = 704,
                                frame_count = 120,
                                animation_speed = animation_speed,
                                scale = 0.5,
                                draw_as_glow = true,
								blend_mode = "additive",
                                stripes = {
                                    {
                                        filename = "__CoreDrill__/graphics/entity/core-extractor-hr-emission-1.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                    {
                                        filename = "__CoreDrill__/graphics/entity/core-extractor-hr-emission-2.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                },
                            },
                        },
                    },
					-- constant_speed=true,
                    -- reset_animation_when_frozen = false,
                },
            },
			frozen_patch = {
				priority = "high",
				sheets = {
					{
						filename = "__CoreDrill__/graphics/entity/core-extractor-hr-frozen-1.png",
						width = 704,
						height = 704,
						scale = 0.5
					},
					{
						filename = "__CoreDrill__/graphics/entity/core-extractor-hr-frozen-2.png",
						width = 704,
						height = 704,
						scale = 0.5
					},
				},
			}
        },
    working_sound = {
        sound = {
            filename = "__CoreDrill__/sound/mixed-drill.ogg",
            volume = 2,
        },
        max_sounds_per_type = 1, -- Limits the number of overlapping sounds
        fade_in_ticks = 4, -- Smooth fade-in effect for sound
        fade_out_ticks = 20, -- Smooth fade-out effect for sound
    },
    energy_usage = "4200kW",
    crafting_speed = 1,
    crafting_categories = {"drill-crafting-category"},
	module_slots = settings.startup["core-drill-module-slot"].value or nil, -- use user-choice module slot
    allowed_effects = {"consumption", "speed", "pollution"}, -- maybe allow quality?
	icons_positioning =
    {
      {inventory_index = defines.inventory.assembling_machine_modules, shift = {0, 1.25}}
    },
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 200 },
      -- drain = "20kW" -- this is "passive" drain; aka doesn't matter at all on non-battery type
    },
    heating_energy = "100kW", --try to show frozen state on aquilo
	collision_box = {{-5.1, -5.1}, {5.1, 5.1}},
	selection_box = {{-5.5, -5.5}, {5.5, 5.5}},
	storage_output_offset = {0, 5.6}, 
	vector_to_place_result = {0, 5.75},
    surface_conditions =
    {
      {
        property = "pressure",
        min = 1
      }
    },
	-- see if can force this from outside landfill area
	-- tile_buildability_rules ={ {area = {{-5.1, -5.1}, {5.1, 5.1}}, required_tiles = {layers = {ground_tile = true}}, colliding_tiles = {layers = {landfill = true}}, remove_on_collision = true} },
}

if settings.startup["core-drill-frozen-graphic"].value then
	-- frozen version. This is basically the same entity with a different graphic, not vulnerable to freezing & should be hidden
	-- look pretty jank so default to false
	local core_drill_frozen = table.deepcopy(core_drill);
	-- bugger, this thing use index instead of index0
	core_drill_frozen.graphics_set.animation.layers[2] = {
		priority = "high",
		width = 704,
		height = 704,
		frame_count = 120,
		animation_speed = animation_speed,
		scale = 0.5,
		blend_mode = "normal",
		stripes = {
			{
				filename = "__CoreDrill__/graphics/entity/core-extractor-hr-frozen-1.png",
				width_in_frames = 8,
				height_in_frames = 8,
			},
			{
				filename = "__CoreDrill__/graphics/entity/core-extractor-hr-frozen-2.png",
				width_in_frames = 8,
				height_in_frames = 8,
			},
		}
	}
	core_drill_frozen.graphics_set.frozen_patch = nil
	core_drill_frozen.heating_energy = nil
	core_drill_frozen.localised_name = {"entity-name.core-drill"}
	core_drill_frozen.name = "core-drill-frozen"

	data:extend({core_drill, core_drill_frozen})
else 
	-- normal mode only have the base drill variant
	data:extend({core_drill})
end