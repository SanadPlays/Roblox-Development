
-- InteractionHandler.lua
-- A reusable handler for Roblox ProximityPrompt interactions.

local InteractionHandler = {}

local connections = {}

function InteractionHandler:Register(prompt, callback)
    if not prompt or not prompt:IsA("ProximityPrompt") then
        warn("InteractionHandler: Invalid ProximityPrompt.")
        return false
    end

    if typeof(callback) ~= "function" then
        warn("InteractionHandler: Callback must be a function.")
        return false
    end

    if connections[prompt] then
        warn("InteractionHandler: Prompt is already registered.")
        return false
    end

    connections[prompt] = prompt.Triggered:Connect(function(player)
        local success, err = pcall(callback, player, prompt)

        if not success then
            warn("InteractionHandler: Callback error - " .. tostring(err))
        end
    end)

    return true
end

function InteractionHandler:Unregister(prompt)
    local connection = connections[prompt]

    if not connection then
        return false
    end

    connection:Disconnect()
    connections[prompt] = nil

    return true
end

function InteractionHandler:UnregisterAll()
    for prompt, connection in pairs(connections) do
        connection:Disconnect()
        connections[prompt] = nil
    end
end

return InteractionHandler
