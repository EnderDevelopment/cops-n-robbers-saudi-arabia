-- Voice: mic volume level tracking for the HUD
-- Uses FiveM voice chat (mumble) talking state via IsPlayerTalking and a volume level toggle.
local voiceLevelIndex = 2 -- 1 = whisper, 2 = normal, 3 = shout (index into Config.VoiceLevels)
local talking = false

CreateThread(function()
    while true do
        Wait(100)
        local player = PlayerId()
        talking = NetworkIsPlayerTalking(player)
        exports.saudi_hud:getHudData().talking = talking
        exports.saudi_hud:getHudData().micLevel = Config.VoiceLevels[voiceLevelIndex]
    end
end)

-- Toggle voice level with a key (default: Capslock + arrow-up style; here: F9)
RegisterCommand('voicelevel', function()
    voiceLevelIndex = (voiceLevelIndex % #Config.VoiceLevels) + 1
    local level = Config.VoiceLevels[voiceLevelIndex]
    -- Apply to mumble proximity if available
    if GetResourceState('pma-voice') == 'started' then
        exports['pma-voice']:overrideProximity(level)
    else
        NetworkSetVoiceChannel(GetPlayerServerId(PlayerId()))
    end
    TriggerEvent('chat:addMessage', { args = { 'VOICE', 'Microphone level: ' .. math.floor(level * 100) .. '%' } })
end, false)

RegisterKeyMapping('voicelevel', 'Toggle microphone volume level', 'keyboard', 'F9')
