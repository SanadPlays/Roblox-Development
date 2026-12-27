
-- PlayerDataUtils.lua
-- Utility functions for managing player data tables.

local PlayerDataUtils = {}

local function deepCopy(original)
    if type(original) ~= "table" then
        return original
    end

    local copy = {}

    for key, value in pairs(original) do
        copy[deepCopy(key)] = deepCopy(value)
    end

    return copy
end

function PlayerDataUtils.CreateDefault(defaultData)
    assert(type(defaultData) == "table", "Expected a table of default data.")

    return deepCopy(defaultData)
end

function PlayerDataUtils.MergeDefaults(playerData, defaultData)
    assert(type(playerData) == "table", "Expected player data to be a table.")
    assert(type(defaultData) == "table", "Expected default data to be a table.")

    local result = deepCopy(playerData)

    for key, defaultValue in pairs(defaultData) do
        if result[key] == nil then
            result[key] = deepCopy(defaultValue)
        elseif type(result[key]) == "table"
            and type(defaultValue) == "table" then

            result[key] = PlayerDataUtils.MergeDefaults(
                result[key],
                defaultValue
            )
        end
    end

    return result
end

function PlayerDataUtils.Reset(playerData, defaultData)
    assert(type(playerData) == "table", "Expected player data to be a table.")
    assert(type(defaultData) == "table", "Expected default data to be a table.")

    for key in pairs(playerData) do
        playerData[key] = nil
    end

    for key, value in pairs(defaultData) do
        playerData[key] = deepCopy(value)
    end

    return playerData
end

return PlayerDataUtils
