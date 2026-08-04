
script.on_event(defines.events.on_built_entity, function(event)
    local entity = event.entity
    if entity.name == "core-drill" then
        entity.set_recipe("drill-producing-recipe")

        entity.recipe_locked = true
    end
end)
