
-- InteractionExample.server.lua
-- Demonstrates how to register a ProximityPrompt interaction.

local InteractionHandler = require(
    game.ServerScriptService.InteractionHandler
)

local interactionPart = workspace:WaitForChild("InteractionPart")

local prompt = interactionPart:WaitForChild("ProximityPrompt")

InteractionHandler:Register(prompt, function(player)
    print(player.Name .. " interacted with the object!")

    -- Place your custom interaction logic here.
end)
