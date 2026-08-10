local animation_speed = 0.5
local frame_count = 100

-- Apply surface conditions based on setting AND Space Age mod
local surface_conditions = {}
if mods["space-age"] and settings.startup["space-lab-restrict-to-space"].value then
  surface_conditions = {
    {
      property = "pressure",
      min = 0,
      max = 0
    }
  }
end

-- Define inputs based on Space Age availability
local inputs
if mods["space-age"] then
  inputs = {
    "automation-science-pack",
    "logistic-science-pack",
    "military-science-pack",
    "chemical-science-pack",
    "production-science-pack",
    "utility-science-pack",
    "space-science-pack",
    "metallurgic-science-pack",
    "agricultural-science-pack",
    "electromagnetic-science-pack",
    "cryogenic-science-pack",
    "promethium-science-pack"
  }
else
  inputs = {
    "automation-science-pack",
    "logistic-science-pack",
    "military-science-pack",
    "chemical-science-pack",
    "production-science-pack",
    "utility-science-pack"
  }
end

data:extend({
  {
    type = "lab",
    name = "space-lab",
    icon = "__SpaceLab__/graphics/icons/quantum-stabilizer-icon.png",
    icon_size = 64,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    minable = {mining_time = 0.5, result = "space-lab"},
    subgroup = "production-machine",
    order = "z-z[space-lab]",
    max_health = 350,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    resistances = {
      {
        type = "fire",
        percent = 70
      }
    },
    collision_box = {{-3.3, -2.8}, {3.3, 2.8}},
    selection_box = {{-3.3, -2.8}, {3.3, 2.8}},
    surface_conditions = surface_conditions,
    match_animation_speed_to_activity = false,
    
    on_animation = {
      layers = {
        {
          filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-shadow.png",
          priority = "high",
          width = 900,
          height = 420,
          frame_count = 1,
          repeat_count = frame_count,
          animation_speed = animation_speed,
          draw_as_shadow = true,
          scale = 0.5
        },
        {
          priority = "high",
          width = 410,
          height = 410,
          frame_count = frame_count,
          animation_speed = animation_speed,
          scale = 0.5,
          stripes = {
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-1.png",
              width_in_frames = 8,
              height_in_frames = 8
            },
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-2.png",
              width_in_frames = 8,
              height_in_frames = 8
            }
          }
        },
        {
          priority = "high",
          width = 410,
          height = 410,
          frame_count = frame_count,
          animation_speed = animation_speed,
          scale = 0.5,
          draw_as_glow = true,
          blend_mode = "additive",
          stripes = {
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-emission-1.png",
              width_in_frames = 8,
              height_in_frames = 8
            },
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-emission-2.png",
              width_in_frames = 8,
              height_in_frames = 8
            }
          }
        }
      }
    },
    off_animation = {
      layers = {
        {
          filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-shadow.png",
          priority = "high",
          width = 900,
          height = 420,
          frame_count = 1,
          repeat_count = frame_count,
          animation_speed = animation_speed,
          draw_as_shadow = true,
          scale = 0.5
        },
        {
          priority = "high",
          width = 410,
          height = 410,
          frame_count = frame_count,
          animation_speed = animation_speed,
          scale = 0.5,
          stripes = {
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-1.png",
              width_in_frames = 8,
              height_in_frames = 8
            },
            {
              filename = "__SpaceLab__/graphics/entity/quantum-stabilizer-hr-animation-2.png",
              width_in_frames = 8,
              height_in_frames = 8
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
    researching_speed = 16,
    inputs = inputs,
    science_pack_drain_rate_percent = 33,
    uses_quality_drain_modifier = true,
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 8 },
      drain = "20kW"
    },
    icons_positioning =
    {
      {inventory_index = defines.inventory.lab_modules, shift = {0, 0.9}},
      {inventory_index = defines.inventory.lab_input, shift = {0, -1.2}, max_icons_per_row = 8}
    },
    energy_usage = "300kW",
    module_slots = 6
  }
})
