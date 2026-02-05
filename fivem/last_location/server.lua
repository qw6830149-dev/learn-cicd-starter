local function getIdentifier(source)
    local identifiers = GetPlayerIdentifiers(source)
    for _, identifier in ipairs(identifiers) do
        if identifier:find('license:') then
            return identifier
        end
    end

    return identifiers[1]
end

local function getStorageKey(source)
    local identifier = getIdentifier(source)
    if not identifier then
        return nil
    end

    return ('last_location:%s'):format(identifier)
end

RegisterNetEvent('last_location:save', function(coords)
    if type(coords) ~= 'table' then
        return
    end

    local key = getStorageKey(source)
    if not key then
        return
    end

    local payload = {
        x = coords.x,
        y = coords.y,
        z = coords.z,
        h = coords.h or 0.0,
    }

    SetResourceKvp(key, json.encode(payload))
end)

RegisterNetEvent('last_location:request', function()
    local key = getStorageKey(source)
    if not key then
        return
    end

    local raw = GetResourceKvpString(key)
    if not raw then
        return
    end

    local ok, coords = pcall(json.decode, raw)
    if not ok then
        return
    end

    TriggerClientEvent('last_location:spawn', source, coords)
end)

AddEventHandler('playerDropped', function()
    local source = source
    if not source then
        return
    end

    local key = getStorageKey(source)
    if not key then
        return
    end

    local ped = GetPlayerPed(source)
    if not ped or ped == 0 then
        return
    end

    local coords = GetEntityCoords(ped)
    if not coords then
        return
    end

    local payload = {
        x = coords.x,
        y = coords.y,
        z = coords.z,
        h = GetEntityHeading(ped),
    }

    SetResourceKvp(key, json.encode(payload))
end)
