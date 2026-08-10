-- Check if the entity count on the surface is at the threshold; if yes, return false
local function check_entity_count_on_surface(entity, threshold)
	local surface_count = entity.surface.count_entities_filtered({name = entity.name})
	return surface_count < threshold
end

-- Helper to return items to player, bot, or ground
local function return_items(event, item_obj)
	local entity = event.entity or event.destination
	if event.player_index then
		local player = game.get_player(event.player_index)
		local inserted = player.insert(item_obj)
		item_obj.count = item_obj.count - inserted
	end
	if item_obj.count > 0 and event.robot then
		local inserted = event.robot.get_inventory(defines.inventory.robot_cargo).insert(item_obj)
		item_obj.count = item_obj.count - inserted
	end
	if item_obj.count > 0 then
		entity.surface.spill_item_stack{
			position = entity.position,
			stack = item_obj,
			force = entity.force,
			allow_belts = false
		}
	end
	entity.destroy()
end

-- Restriction for SpaceLab per-surface limit
local function space_lab_restriction(event)
	local entity = event.entity
	if entity.name == "space-lab" then
		local allowed = true
		local reason = nil
		
		-- Check per-surface limit
		local lab_allowed_count = settings.startup["space-lab-per-surface"].value
		if lab_allowed_count > 0 then
			allowed = check_entity_count_on_surface(entity, lab_allowed_count)
			if not allowed then
				reason = {"cant-build-reason.you-can-only-build-x-y-per-surface", lab_allowed_count, entity.localised_name}
			end
		end
		
		-- If not allowed, return the item and notify the player
		if not allowed then
			local item_to_return = {name = entity.name, count = 1}
			return_items(event, item_to_return)
			if event.player_index then
				local player = game.get_player(event.player_index)
				player.create_local_flying_text{
					text = reason,
					create_at_cursor = true
				}
			end
		end
	end
end

script.on_event(defines.events.on_built_entity, space_lab_restriction)
