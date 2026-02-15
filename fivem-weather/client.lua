local TARGET_HOUR = 11
local TARGET_MINUTE = 0
local TARGET_SECOND = 0
local WEATHER_TYPE = 'EXTRASUNNY'

local function applyWeatherAndTime()
    ClearOverrideWeather()
    ClearWeatherTypePersist()

    SetWeatherTypePersist(WEATHER_TYPE)
    SetWeatherTypeNow(WEATHER_TYPE)
    SetWeatherTypeNowPersist(WEATHER_TYPE)
    SetOverrideWeather(WEATHER_TYPE)

    NetworkOverrideClockTime(TARGET_HOUR, TARGET_MINUTE, TARGET_SECOND)
end

local function startLock()
    applyWeatherAndTime()

    CreateThread(function()
        while true do
            applyWeatherAndTime()
            Wait(10000)
        end
    end)
end

AddEventHandler('playerSpawned', function()
    startLock()
end)

CreateThread(function()
    startLock()
end)
