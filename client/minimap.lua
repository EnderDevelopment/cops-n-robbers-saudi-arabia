-- Minimap setup: rectangular minimap + right-side minimap repositioning
CreateThread(function()
    -- Rectangular minimap
    SetMinimapClipType(0)
    SetMinimapComponentPosition('minimap', 'L', 'B', -0.0100, -0.0300, 0.1800, 0.2580)
    SetMinimapComponentPosition('minimap_mask', 'L', 'B', 0.2000, 0.0, 0.0650, 0.2000)
    SetMinimapComponentPosition('minimap_blur', 'L', 'B', -0.0100, 0.0150, 0.2520, 0.3380)
    SetMinimapComponentPosition('voice', 'L', 'T', -0.0050, -0.0350, 0.0110, 0.0140)

    local minimapRequest = RequestScaleformMovie('minimap')
    while not HasScaleformMovieLoaded(minimapRequest) do
        Wait(10)
    end
    SetRadarBigmapEnabled(true, false)
    Wait(0)
    SetRadarBigmapEnabled(false, false)
end)

-- Drawing helpers
local function drawRect(x, y, w, h, r, g, b, a)
    DrawRect(x + w / 2, y + h / 2, w, h, r, g, b, a)
end

local function drawText(text, x, y, scale, r, g, b, a, center)
    SetTextFont(4)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextEntry('STRING')
    AddTextComponentString(text)
    if center then SetTextCentre(true) end
    SetTextOutline()
    DrawText(x, y)
end

local function drawProgressBar(x, y, w, h, pct, color)
    -- background
    drawRect(x, y, w, h, 30, 30, 34, 220)
    -- fill
    local fill = w * math.max(0.0, math.min(1.0, pct))
    if fill > 0 then
        drawRect(x, y, fill, h, color[1], color[2], color[3], color[4])
    end
end

-- Left panel: name, ID, health/armor/mic bars on the minimap
CreateThread(function()
    while true do
        Wait(0)
        local hud = exports.saudi_hud:getHudData()
        local c = Config.Colors

        -- Panel background above the minimap
        drawRect(0.012, 0.735, 0.175, 0.115, c.background[1], c.background[2], c.background[3], c.background[4])

        if Config.ShowName then
            drawText(hud.name .. ' (' .. hud.id .. ')', 0.018, 0.737, 0.32, c.text[1], c.text[2], c.text[3], c.text[4], false)
        elseif Config.ShowID then
            drawText('ID: ' .. hud.id, 0.018, 0.737, 0.32, c.text[1], c.text[2], c.text[3], c.text[4], false)
        end

        if Config.ShowHealth then
            drawText('~g~HP', 0.018, 0.765, 0.24, c.health[1], c.health[2], c.health[3], 255, false)
            drawProgressBar(0.055, 0.768, 0.125, 0.014, hud.health / 100, c.health)
        end

        if Config.ShowArmor then
            drawText('~b~AR', 0.018, 0.790, 0.24, c.armor[1], c.armor[2], c.armor[3], 255, false)
            drawProgressBar(0.055, 0.793, 0.125, 0.014, hud.armor / 100, c.armor)
        end

        if Config.ShowMic then
            local micTxt = hud.talking and '~y~MIC TALKING' or '~y~MIC ' .. math.floor(hud.micLevel * 100) .. '%'
            drawText(micTxt, 0.018, 0.815, 0.24, c.mic[1], c.mic[2], c.mic[3], 255, false)
            drawProgressBar(0.055, 0.818, 0.125, 0.014, hud.micLevel, c.mic)
        end
    end
end)
