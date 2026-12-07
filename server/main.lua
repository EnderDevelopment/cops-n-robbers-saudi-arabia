-- Server state per player
local playerData = {}

local function ensureData(src)
    if not playerData[src] then
        playerData[src] = {
            id = src,
            name = GetPlayerName(src) or 'Unknown',
            money = Config.StartingMoney,
            bank = Config.StartingBank,
            joined = os.time(),
            location = 'Unknown',
        }
    end
    return playerData[src]
end

RegisterNetEvent('saudi_hud:playerJoined', function()
    local src = source
    local data = ensureData(src)
    TriggerClientEvent('saudi_hud:sync', src, data)
    TriggerClientEvent('saudi_hud:welcome', src, data.id, data.name, data.money)
end)

AddEventHandler('playerDropped', function()
    playerData[source] = nil
end)

-- Clients ask for money changes (works standalone; can be replaced by a framework bridge)
RegisterNetEvent('saudi_hud:addMoney', function(amount, toBank)
    local src = source
    local data = ensureData(src)
    amount = tonumber(amount) or 0
    if toBank then
        data.bank = math.max(0, data.bank + amount)
    else
        data.money = math.max(0, data.money + amount)
    end
    TriggerClientEvent('saudi_hud:sync', src, data)
end)

RegisterNetEvent('saudi_hud:setMoney', function(amount, toBank)
    local src = source
    local data = ensureData(src)
    amount = math.max(0, tonumber(amount) or 0)
    if toBank then data.bank = amount else data.money = amount end
    TriggerClientEvent('saudi_hud:sync', src, data)
end)

RegisterNetEvent('saudi_hud:reportLocation', function(zoneName)
    local src = source
    local data = ensureData(src)
    data.location = tostring(zoneName)
end)

-- Public API for other resources
exports('getPlayerData', function(src) return playerData[src] end)
exports('addMoney', function(src, amount, toBank)
    local data = ensureData(src)
    if toBank then data.bank = data.bank + amount else data.money = data.money + amount end
    TriggerClientEvent('saudi_hud:sync', src, data)
end)
