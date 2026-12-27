
-- PlayerDataExample.server.lua
-- Demonstrates how to initialize player data using PlayerDataUtils.

local Players = game:GetService("Players")

local PlayerDataUtils = require(
    game.ServerScriptService.PlayerDataUtils
)

local DEFAULT_DATA = {
    Coins = 0,
    Level = 1,

    Settings = {
        Music = true,
        Effects = true,
    }
}

local playerData = {}

Players.PlayerAdded:Connect(function(player)
    local data = PlayerDataUtils.CreateDefault(DEFAULT_DATA)

    playerData[player.UserId] = data

    print("Initialized data for " .. player.Name)
end)

Players.PlayerRemoving:Connect(function(player)
    playerData[player.UserId] = nil
end)
