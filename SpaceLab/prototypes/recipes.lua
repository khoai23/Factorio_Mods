data:extend({
  {
    type = "recipe",
    name = "space-lab",
    enabled = false,
    energy_required = 15,
    category = "crafting",
    group = "production",
    subgroup = "production-machine",
    order = "g[lab]-b[space-lab]",
    ingredients = {
      {type = "item", name = "quantum-processor", amount = 20},
      {type = "item", name = "superconductor", amount = 50},
      {type = "item", name = "advanced-circuit", amount = 100},
      {type = "item", name = "refined-concrete", amount = 200}
    },
    results = {
      {type = "item", name = "space-lab", amount = 1}
    }
  }
})
