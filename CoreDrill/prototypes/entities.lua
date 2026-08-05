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

data:extend({
  {
    type = "assembling-machine",
    name = "core-drill",
    icon = "__CoreDrill__/graphics/icons/ancient-drill.png",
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
    module_specification = {
      module_slots = 5,
    },
    fluid_boxes = drill_fluid_boxes,
    graphics_set = {
            always_draw_idle_animation  = true,
            idle_animation = {
                layers = {
                    {
                        filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-shadow.png",
                        priority = "high",
                        width = 1400,
                        height = 1400,
                        frame_count = 1,
                        repeat_count = 1,
                        animation_speed = 0.5,
                        draw_as_shadow = true,
                        scale = 0.5,
                    },
                    {
                        filename = "__CoreDrill__/graphics/entity/ancient-drill-big.png",
                        priority = "high",
                        width = 640,
                        height = 640,
                        frame_count = 1,

                        animation_speed = 0.5,
                        draw_as_shadow = false,
                        scale = 0.55,
                    },
                },
            },
            working_visualisations = {
                {
                    fadeout = true,
                    sync_fadeout = true,
                    always_draw = true,
                    constant_speed = true,
                    animation = {
                        layers = {
                            {
                                filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-shadow.png",
                                priority = "high",
                                width = 1400,
                                height = 1400,
                                frame_count = 1,
                                repeat_count = 120,
                                animation_speed = 0.5,
                                draw_as_shadow = true,
                                scale = 0.5,
                            },
                            {
                                priority = "high",
                                width = 704,
                                height = 704,
                                frame_count = 120,
                                animation_speed = 0.5,
                                scale = 0.5,
                                draw_as_light = true,
                                blend_mode = "additive",
                                stripes = {
                                    {
                                        filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-animation-emission-1.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                    {
                                        filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-animation-emission-2.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                },
                            },
                            {
                                priority = "high",
                                width = 704,
                                height = 704,
                                frame_count = 120,
                                animation_speed = 0.5,
                                scale = 0.5,
                                stripes = {
                                    {
                                        filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-animation-1.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                    {
                                        filename = "__CoreDrill__/graphics/entity/ancient-drill-hr-animation-2.png",
                                        width_in_frames = 8,
                                        height_in_frames = 8,
                                    },
                                },
                            },
                        },
                    },
                    reset_animation_when_frozen = true,
                },
            },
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
    energy_usage = "1800kW",
    crafting_speed = 1,
    crafting_categories = {"drill-crafting-category"},
    ingredient_count = 2,
    allowed_effects = {"consumption", "speed", "pollution"}, -- maybe allow quality?
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 200 },
      drain = "20kW"
    },
	collision_box = {{-5.1, -5.1}, {5.1, 5.1}},
	selection_box = {{-5.5, -5.5}, {5.5, 5.5}},
	storage_output_offset = {0, 5.6}, 
	vector_to_place_result = {0, 5.75},
    surface_conditions =
    {
      {
        property = "pressure",
        min = 0,
        max = 0
      }
    },
  }
})
