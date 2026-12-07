-- Arabic digits 0-9
local arabicDigits = { ['0']='٠', ['1']='١', ['2']='٢', ['3']='٣', ['4']='٤', ['5']='٥', ['6']='٦', ['7']='٧', ['8']='٨', ['9']='٩' }

local function toArabicDigits(str)
    return (tostring(str):gsub('%d', arabicDigits))
end

-- Hijri conversion (Kuwaiti algorithm by Saleh Al-Ali)
local function gregorianToHijri(y, m, d)
    local jd = math.floor((1461 * (y + 4800 + math.floor((m - 14) / 12))) / 4)
        + math.floor((367 * (m - 2 - 12 * math.floor((m - 14) / 12))) / 12)
        - math.floor((3 * math.floor((y + 4900 + math.floor((m - 14) / 12)) / 100)) / 4)
        + d - 32075
    local l = jd - 1948440 + 10632
    local n = math.floor((l - 1) / 10666)
    l = l - 10666 * n + 9978
    local k = math.floor(l / 3554)
    l = l - 3554 * k + 1
    local hy = 429 * n + 100 * k + math.floor(l / 31) + 384 -- Hijri year
    local hm = math.floor((l - 31 * math.floor(l / 31)) / 30) + 1 -- approx month
    hm = math.floor(l / 31) + 1
    local hd = l - 30 * hm + 31
    if hd < 1 then hd = 1 end
    return hy, hm, hd
end

local arabicMonths = { 'محرم', 'صفر', 'ربيع الأول', 'ربيع الثاني', 'جمادى الأولى', 'جمادى الآخرة', 'رجب', 'شعبان', 'رمضان', 'شوال', 'ذو القعدة', 'ذو الحجة' }
local arabicDays = { 'الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت' }

local function arabicDate(osTime)
    local t = os.date('*t', osTime)
    local dayName = arabicDays[(tonumber(os.date('!w', osTime)) % 7) + 1]
    if Config.UseHijriCalendar then
        local hy, hm, hd = gregorianToHijri(t.year, t.month, t.day)
        return dayName .. ' ' .. toArabicDigits(hd) .. ' ' .. arabicMonths[hm] .. ' ' .. toArabicDigits(hy)
    else
        return dayName .. ' ' .. toArabicDigits(t.year) .. '/' .. toArabicDigits(t.month) .. '/' .. toArabicDigits(t.day)
    end
end

local function arabicClock(osTime)
    local t = os.date('*t', osTime)
    local hour = (t.hour + Config.TimezoneOffset) % 24
    local period = hour < 12 and 'ص' or 'م'
    local h12 = hour % 12
    if h12 == 0 then h12 = 12 end
    return toArabicDigits(string.format('%02d:%02d', h12, t.min)) .. ' ' .. period
end

-- HUD state
local hud = {
    id = 0,
    name = '',
    money = 0,
    bank = 0,
    location = '...',
    health = 100,
    armor = 0,
    micLevel = 0,
    talking = false,
    date = '',
    clock = '',
}

RegisterNetEvent('saudi_hud:sync', function(data)
    hud.id = data.id or hud.id
    hud.name = data.name or hud.name
    hud.money = data.money or hud.money
    hud.bank = data.bank or hud.bank
    hud.location = data.location or hud.location
end)

RegisterNetEvent('saudi_hud:welcome', function(pid, pname, money)
    hud.id = pid
    hud.name = pname
    hud.money = money
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(('~g~Welcome! ~w~ID: %d | %s | Money: $%d'):format(pid, pname, money))
    EndTextCommandThefeedPostTicker(false, true)
end)

-- Report the current street/zone name to the server for the location display
local locationTimer = 0
local function updateLocation()
    if locationTimer > GetGameTimer() then return end
    locationTimer = GetGameTimer() + 2000
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local street = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.x, coords.y, coords.z))
    local zone = GetLabelText(GetNameOfZone(coords.x, coords.y, coords.z))
    local loc = zone ~= '' and zone or street
    if loc ~= hud.location and loc ~= '' then
        hud.location = loc
        TriggerServerEvent('saudi_hud:reportLocation', loc)
    end
end

local refreshTimer = 0
CreateThread(function()
    TriggerServerEvent('saudi_hud:playerJoined')
    while true do
        Wait(Config.RefreshInterval)
        local ped = PlayerPedId()
        hud.health = math.floor((GetEntityHealth(ped) - 100) / 100 * 100)
        hud.health = math.max(0, math.min(100, hud.health))
        hud.armor = math.floor(GetPedArmour(ped))
        if refreshTimer < GetGameTimer() then
            refreshTimer = GetGameTimer() + 1000
            hud.date = arabicDate(os.time())
            hud.clock = arabicClock(os.time())
        end
        updateLocation()
    end
end)

exports('getHudData', function() return hud end)
exports('toArabicDigits', toArabicDigits)
