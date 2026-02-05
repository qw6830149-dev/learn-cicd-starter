local hasSpawnedFromSave = false
local awaitingSpawn = false

local function sendCurrentPosition()
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        return
    end

    local coords = GetEntityCoords(ped)
    TriggerServerEvent('last_location:save', { x = coords.x, y = coords.y, z = coords.z })
end

RegisterNetEvent('last_location:spawn', function(coords)
    if hasSpawnedFromSave or not coords then
        return
    end

    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        return
    end

    hasSpawnedFromSave = true
    awaitingSpawn = false

    SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false)
    SetEntityHeading(ped, coords.h or 0.0)
end)

AddEventHandler('playerSpawned', function()
    if hasSpawnedFromSave or awaitingSpawn then
        return
    end

    awaitingSpawn = true
    TriggerServerEvent('last_location:request')
end)

CreateThread(function()
    while true do
        Wait(Config.SaveIntervalMs)
        sendCurrentPosition()
    end
end)

AddEventHandler('onClientResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end

    sendCurrentPosition()
end)
