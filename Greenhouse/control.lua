-- set & lock the only viable recipe for the surface: bioflux on nauvis/gleba, wood-growing everywhere else
-- if the recipe can't be set; this will undo the construction
local function autoset_greenhouse_recipe(entity)
	local surface_name = entity.surface.name
	local recipe_name = "greenhouse-grow-wood"
	if surface_name == "nauvis" or surface_name == "gleba" then
		recipe_name = "greenhouse-bioflux"
	end
	local ok, result = pcall(entity.set_recipe, entity, recipe_name)
	if not (ok and result) then
		return false
	end
	entity.recipe_locked = true
	return true
end

-- helper to return all items in the order of player -> bot -> on ground (from CoreDrill)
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

local function greenhouse_restriction(event)
	local entity = event.entity
	if entity.name == "greenhouse" then
		if not autoset_greenhouse_recipe(entity) then
			return_items(event, {name = "greenhouse", count = 1, quality = entity.quality})
			if event.player_index then
				local player = game.get_player(event.player_index)
				player.create_local_flying_text{
					text = {"greenhouse-cant-build.no-recipe"},
					create_at_cursor = true,
				}
			end
		end
	end
end

script.on_event(defines.events.on_built_entity, greenhouse_restriction)
script.on_event(defines.events.on_robot_built_entity, greenhouse_restriction)
