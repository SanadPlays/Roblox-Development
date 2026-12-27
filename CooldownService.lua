
-- CooldownService.lua
-- A reusable cooldown manager for Roblox projects.

local CooldownService = {}

local cooldowns = {}

function CooldownService:Start(player, action, duration)
    if not player or not action or duration <= 0 then
        return false
    end

    local userId = player.UserId
    cooldowns[userId] = cooldowns[userId] or {}

    local currentTime = os.clock()
    local expiration = cooldowns[userId][action]

    if expiration and expiration > currentTime then
        return false
    end

    cooldowns[userId][action] = currentTime + duration

    return true
end

function CooldownService:GetRemaining(player, action)
    local playerCooldowns = cooldowns[player.UserId]

    if not playerCooldowns then
        return 0
    end

    local expiration = playerCooldowns[action]

    if not expiration then
        return 0
    end

    return math.max(0, expiration - os.clock())
end

function CooldownService:ClearPlayer(player)
    cooldowns[player.UserId] = nil
end

function CooldownService:IsOnCooldown(player, action)
    return self:GetRemaining(player, action) > 0
end

return CooldownService
