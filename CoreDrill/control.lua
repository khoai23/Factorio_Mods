-- check if the entity number on the surface is at the threshold; if yes, return false
local function check_entity_count_on_surface(entity, threshold)
	local surface_count = entity.surface.count_entities_filtered({name=entity.name})
	return surface_count <= threshold
end 

-- set the recipe basing on the setting & surface. Use direct naming check atm.
-- if recipe can't be set; this will undo the construction.
local function autoset_core_drill_recipe(entity)
	local super_mode = settings.startup["core-drill-super-recipe"].value
	local recipe_set = false
	if super_mode == "all" then 
		entity.set_recipe("drill-producing-recipe-everything")
		recipe_set = true
	else
		if entity.surface.name == "nauvis" then
			if super_mode == "nauvis-only" then
				entity.set_recipe("drill-producing-recipe-everything")
			else 
				entity.set_recipe("drill-producing-recipe-nauvis")
			end
			recipe_set = true
		end
		if entity.surface.name == "fulgora" then
			entity.set_recipe("drill-producing-recipe-fulgora")
			recipe_set = true
		end
		if entity.surface.name == "vulcanus" then
			entity.set_recipe("drill-producing-recipe-vulcanus")
			recipe_set = true
		end
		if entity.surface.name == "gleba" then
			entity.set_recipe("drill-producing-recipe-gleba")
			recipe_set = true
		end
		if entity.surface.name == "aquilo" then
			entity.set_recipe("drill-producing-recipe-aquilo")
			recipe_set = true
		end
	end
	-- lock the recipe afterward
	entity.recipe_locked = true
	return recipe_set
end

-- helper to return all items in the order of player -> bot -> on ground.
-- item_obj should contain name, count & any property relevant (eg quality)
local function return_items(event, item_obj)
	local entity = event.entity or event.destination
	if event.player_index then
		local player = game.get_player(event.player_index)
		local inserted = player.insert(item_obj)
		item_obj.count = item_obj.count - inserted
	end
	if item_obj.count > 0 then
		if event.robot then
		local inserted = event.robot.get_inventory(defines.inventory.robot_cargo).insert(item_obj)
		item_obj.count = item_obj.count - inserted
		end
	end
	if item_obj.count > 0 then
		entity.surface.spill_item_stack{
			position = entity.position,
			stack = item_obj,
			force = entity.force,
			allow_belts = false,
		}
	end
	entity.destroy()
end

local use_frozen_graphic =  settings.startup["core-drill-frozen-graphic"].value
-- restriction on drill. TODO consider if can filter to only core-drill events by declaration
local function core_drill_restriction(event)
	local entity = event.entity
	if entity.name == "core-drill" then
		-- if on aquilo + frozen-graphic, destroy this entity and create the "core-drill-frozen" variant
		if use_frozen_graphic and entity.surface.name == "aquilo" and then
			local surface = entity.surface
			local frozen_replacement = {name="core-drill-frozen", position=entity.position, quality=entity.quality, force=entity.force, create_build_effect_smoke=false}
			entity.destroy()
			entity = surface.create_entity(frozen_replacement)
		end
		
		local allowed = true
		local reason = nil
		-- check for allowed count of the drill; if exceeding the limit, this set allowed = false. 0 mean no limit
		local drill_allowed_count = settings.startup["core-drill-per-surface"].value
		if allowed and drill_allowed_count > 0 then
			allowed = check_entity_count_on_surface(entity, drill_allowed_count)
			if not allowed then
				reason = {"cant-build-reason.you-can-only-build-x-y-per-surface", drill_allowed_count, prototypes.entity["core-drill"].localised_name}
			end
		end
		
		-- then automatically set the recipe; if this fail, also set allowed = false
		if allowed then
			allowed = autoset_core_drill_recipe(entity)
			if not allowed then
				reason = {"cant-build-reason.core-drill-has-no-recipe-surface"}
			end
		end
		
		-- if either way failed, remove the entity and also ping player if they directly placed the item
		-- use fixed name since the entity may end up as the core-drill-frozen ver.
		if not allowed then
			local item_to_return = {name = "core-drill", count = 1, quality = entity.quality}
			return_items(event, item_to_return)
			if event.player_index then
				player = game.get_player(event.player_index)
				player.create_local_flying_text{
					text = reason,
					create_at_cursor = true,
				}
			end
		end 
	end 
end

script.on_event(defines.events.on_built_entity, core_drill_restriction)
script.on_event(defines.events.on_robot_built_entity, core_drill_restriction)