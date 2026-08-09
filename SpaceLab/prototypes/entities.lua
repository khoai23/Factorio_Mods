local animation_speed = 0.2

data:extend({
  {
    type = "lab",
    name = "space-lab",
    icon = "__SpaceLab__/graphics/entity/quantum-stabilizer-icon.png",
    icon_size = 64,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    minable = {mining_time = 0.5, result = "space-lab"},
    subgroup = "production-machine",
    order = "z-z[z-lab]",
    max_health = 350,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    resistances = {
      {
        type = "fire",
        percent = 70
      }
    },
    collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
    selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
    surface_conditions = {
      {
        property = "pressure",
        min = 0
      }
    },
    match_animation_speed_to_activity = false,
    graphics_set = {
      animation = {
        layers = {
          {
            filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-shadow.png",
            priority = "high",
            width = 1024,
            height = 1024,
            frame_count = 1,
            repeat_count = 32,
            animation_speed = animation_speed,
            draw_as_shadow = true,
            scale = 0.5
          },
          {
            filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-1.png",
            priority = "high",
            width = 512,
            height = 512,
            frame_count = 32,
            animation_speed = animation_speed,
            scale = 0.5,
            stripes = {
              {
                filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-1.png",
                width_in_frames = 8,
                height_in_frames = 4
              },
              {
                filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-2.png",
                width_in_frames = 8,
                height_in_frames = 4
              }
            }
          }
        }
      },
      working_visualisations = {
        {
          secondary_draw_order = 127,
          fadeout = true,
          sync_fadeout = true,
          always_draw = true,
          animation = {
            layers = {
              {
                priority = "high",
                width = 512,
                height = 512,
                frame_count = 32,
                animation_speed = animation_speed,
                scale = 0.5,
                draw_as_glow = true,
                blend_mode = "additive",
                stripes = {
                  {
                    filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-emission-1.png",
                    width_in_frames = 8,
                    height_in_frames = 4
                  },
                  {
                    filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-emission-2.png",
                    width_in_frames = 8,
                    height_in_frames = 4
                  }
                }
              }
            }
          }
        }
      }
    },
    working_sound = {
      sound = {
        filename = "__base__/sound/lab.ogg",
        volume = 0.7
      },
      max_sounds_per_type = 3
    },
    researching_speed = 2,
    inputs = {
      "automation-science-pack",
      "logistic-science-pack",
      "military-science-pack",
      "chemical-science-pack",
      "production-science-pack",
      "utility-science-pack"
    },
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 8 }
    },
    energy_usage = "300kW",
    module_slots = 4
  }
})
