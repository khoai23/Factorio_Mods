-- Craft ingredient. Two versions for SA/base variant

local wood_landfill_recipe = { -- making landfill with wood + steel + stone; this is expected to be useful on base game Nauvis (to get rid fo the wood) and 
	type = "recipe",
	name = "wood-landfill",
	energy_required = 0.5,
	enabled = false,
	auto_recycle = false,
	category = "crafting",
	ingredients =
	{
	  {type = "item", name = "stone", amount = 10}, --trade 40 stone for 20 wood + 2 steel
	  {type = "item", name = "wood", amount = 20},
	  {type = "item", name = "steel", amount = 2},
	},
	results = {{type="item", name="landfill", amount=1}}
}

local pyrolysis_recipe = { -- wood-to-coal recipe, this uses smelting class so furnace can produce. This should be a net loss recipe regarding power (50% in energy base, so electric furnace only recoup up to 75% of energy + all the electricity)
	type = "recipe",
    name = "pyrolysis-recipe",
    category = "smelting"
    auto_recycle = false,
    energy_required = 6.4,
    ingredients = {{type = "item", name = "wood", amount = 4}},
    results = {{type="item", name="coal", amount=1}},
    allow_productivity = true,
    enabled = false
}

if mods["space-age"] then 
	data:extend({
		wood_landfill_recipe, pyrolysis_recipe,
		-- SA-specific recipes
		-- nauvis organic self-sufficient chain. Idea is wood -> spoilage -> nutrient -> fish -> bioflux -> biter eggs
		{ -- rotting wood -> spoilage (5 w -> 10 spoilage atm). Used for powering the rest of the organic chain on Nauvis
			type = "recipe",
			name = "wood-rotting",
			icon = "__space-age__/graphics/icons/spoilage.png", --placeholder, TODO make own.
			category = "organic",
			subgroup = "agriculture-products",
			order = "a[organic-products]-z[wood-rotting]",
			auto_recycle = false,
			energy_required = 12,
			ingredients =
			{
			  {type = "item", name = "spoilage", amount = 10, ignored_by_stats = 10}
			  {type = "item", name = "wood", amount = 5}
			},
			results =
			{
			  {type = "item", name = "spoilage", amount = 20, ignored_by_stats = 10}
			},
			allow_productivity = true,
			enabled = false,
			crafting_machine_tint =
			{ -- using nutrient tint atm
				primary = {r = 0.8, g = 0.9, b = 1, a = 1.000},
				secondary = {r = 0.5, g = 0.5, b = 0.8, a = 1.000},
			}
		}, 
		{ -- fish -> bioflux (1 fish -> 2 flux); since the ratio when using fish/flux to make nutrient is (2:5), this is reduced to require prod bonus + biochamber to gain more
			type = "recipe",
			name = "fish-to-bioflux",
			icon = "__space-age__/graphics/icons/bioflux.png", --placeholder, TODO make own.
			category = "organic",
			subgroup = "agriculture-products",
			order = "a[organic-products]-g[bioflux]",
			auto_recycle = false,
			enabled = false,
			allow_productivity = true,
			energy_required = 2,
			ingredients = {{type = "item", name = "fish", amount = 1}},
			results = {{type="item", name="bioflux", amount=2}},
			crafting_machine_tint =
			{
				primary = {r = 0.3, g = 0.9, b = 0.8, a = 1.000},
				secondary = {r = 0.8, g = 0.5, b = 0.3, a = 1.000},
			}
		},
		-- fulgora tweak - allow holmium ore to process directly into equivalent plates.
		{ -- 2 ore -> 100 solution -> 5 plates (no prod involved yet); so this will get 1 ore -> 1 plates (plus the )to penalize. Default to 'cryogenics'; consider if this should be in chemistry-or-cryogenics instead
			type = "recipe",
			name = "direct-holmium-plate",
			icon = "__base__/graphics/icons/holmium-plate.png", --placeholder, TODO make own.
			category = "cryogenics",
			subgroup = "fulgora-processes",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
			  {type = "item", name = "holmium-ore", amount = 1},
			  {type = "item", name = "stone", amount = 1},
			  {type = "fluid", name = "water", amount = 20},
			},
			energy_required = 3,
			results = {{type="item", name="holmium-plate", amount=1}},
			allow_productivity = true,
			crafting_machine_tint =
			{
			  primary = {r = 0.000, g = 0.000, b = 0.000, a = 1.000}, -- #000000ff
			  secondary = {r = 0.293, g = 0.293, b = 0.293, a = 1.000}, -- #4a4a4aff
			  tertiary = {r = 0.199, g = 0.179, b = 0.070, a = 1.000}, -- #322d11ff
			  quaternary = {r = 0.293, g = 0.293, b = 0.293, a = 1.000}, -- #4a4a4aff
			}
		},
		-- vulcanus tweak - adding several iron-heavy recipes (engine, rails, reinforced concrete etc). TODO put this in a separate table for the alloy forge if that is available.
		{ -- engine casting recipe. This is intentionally less efficient & quality locked (cant put quality mod), so it's broadly more useful on smaller builds where resource efficiency is not relevant. 1 steel, 1 iron, 2 pipe = 30 + 20 + 2x10 = 70 molten; this will cost exactly that. the losses are in quality locks and operation chains.
			type = "recipe",
			name = "engine-unit-from-molten-iron",
			category = "metallurgy",
			subgroup = "vulcanus-processes",
			order = "b[casting]-f[engine]",
			icon = "__base__/graphics/icons/engine-unit.png", --placeholder, TODO make own.
			enabled = false,
			ingredients = {{type = "fluid", name = "molten-iron", amount = 80}},
			energy_required = 12,
			allow_decomposition = false,
			auto_recycle = false,
			results = {{type = "item", name = "engine-unit", amount = 1}}
			allow_quality = false
		},
		{ -- rail. This is efficient since the foundry use will give 50% to prod anyway and I don't want to compensate over that. 1 steel + 1 stick = 30 + 5 = 35, this is 2x in all case to make it feel more bulk. Rail is not going to get 
			type = "recipe",
			name = "rail-from-molten-iron",
			category = "metallurgy",
			subgroup = "vulcanus-processes",
			order = "b[casting]-f[rail]",
			icon = "__base__/graphics/icons/rail.png", --placeholder, TODO make own.
			enabled = false,
			ingredients =
			{
			  {type = "item", name = "stone", amount = 2},
			  {type = "fluid", name = "molten-iron", amount = 70},
			},
			energy_required = 2,
			allow_decomposition = false,
			auto_recycle = false,
			results = {{type = "item", name = "rail", amount = 4}}
		},
		{ -- refined concrete direct cast. Similar idea as before, this is less efficient than doing it in chain, but is useful for quality fudging. 10 brick -> 20 concrete -> 10 refined => 2x20 (concrete) + 30 + 8x5 = 110
			type = "recipe",
			name = "refined-concrete-from-molten-iron",
			category = "metallurgy",
			subgroup = "vulcanus-processes",
			order = "b[casting]-f[rail]",
			icon = "__base__/graphics/icons/refined-concrete.png", --placeholder, TODO make own.
			enabled = false,
			ingredients =
			{
			  {type = "fluid", name = "molten-iron", amount = 110},
			  {type = "fluid", name = "water", amount = 200},
			  {type = "item", name = "stone-brick", amount = 10},
			},
			energy_required = 20, -- a bit smaller than combined
			allow_decomposition = false,
			auto_recycle = false,
			results = {{type = "item", name = "refined-concrete", amount = 10}}
			allow_productivity = true,
		},
		-- space tweak to give stone + steam for space self-sufficiency.
		{ -- combining carbon + metallic to get stone. This should be all original resources.
			type = "recipe",
			name = "stone-asteroid-crushing",
			icon = "__space-age__/graphics/icons/metallic-asteroid-crushing.png", --placeholder, TODO make own.
			category = "crushing",
			subgroup="space-crushing",
			order = "b-a-d",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
			  {type = "item", name = "metallic-asteroid-chunk", amount = 1},
			  {type = "item", name = "carbonic-asteroid-chunk", amount = 1},
			},
			energy_required = 4,
			results =
			{
			  {type = "item", name = "stone", amount = 20},
			  {type = "item", name = "metallic-asteroid-chunk", amount = 1, probability = 0.2}
			  {type = "item", name = "carbonic-asteroid-chunk", amount = 1, probability = 0.2}
			},
			allow_productivity = true,
			allow_decomposition = false
		},
		{ -- boiling water using electric power, because it's rather obviously possible. TODO consider if this can cause a power loop
			type = "recipe",
			name = "water-boiling",
			icon = "__base__/graphics/icons/fluid/steam.png"
			category = "chemistry",
			subgroup = "fluid-recipes",
			order = "d[other-chemistry]-b[water-boiling]",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
			  {type = "fluid", name = "water", amount = 10},
			},
			energy_required = 10,
			results =
			{
			  {type = "fluid", name = "steam", amount = 900, temperature = 165},
			},
			show_amount_in_title = false,
			allow_decomposition = false,
			allow_quality = false,
			allow_productivity = false,
			crafting_machine_tint =
			{
			  primary = {r = 0.409, g = 0.694, b = 0.895, a = 1.000}, -- #68b0e4ff
			  secondary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000}, -- #fffefeff
			  tertiary = {r = 0.540, g = 0.520, b = 0.520, a = 1.000}, -- #898484ff
			  quaternary = {r = 0.750, g = 0.750, b = 0.750, a = 1.000}, -- #bfbfbfff
			}
		},
	})
else
	-- for base game, only add the shared recipe
	data:extend({
		wood_landfill_recipe, pyrolysis_recipe
	})
end

-- shared unlock section -> landfill & coal recipe is available after landfill & coal-liquefaction in particular 
local coal_liquefaction_tech = data.raw["technology"]["coal-liquefaction"]
table.insert(coal_liquefaction_tech["effect"], {type = "unlock-recipe", recipe = "pyrolysis-recipe",});
local landfill_tech = data.raw["technology"]["landfill"]
table.insert(landfill_tech["effect"], {type = "unlock-recipe", recipe = "wood-landfill",});