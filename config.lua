Config = {}

-- Language / locale of the HUD
Config.Locale = 'ar-SA'

-- Timezone offset (hours) applied to the server clock. Saudi Arabia = UTC+3
Config.TimezoneOffset = 3

-- Use the Arabic (Hijri) calendar for the date display
Config.UseHijriCalendar = true

-- First join money given to a new player
Config.StartingMoney = 5000
Config.StartingBank = 10000

-- How often (ms) the HUD refreshes its data
Config.RefreshInterval = 250

-- Mic (voice) volume settings
Config.VoiceLevels = { 0.33, 0.66, 1.0 } -- whisper, normal, shout
Config.VoiceKey = 'Z'                     -- default push-to-talk style key (input index 249 = N, see voice.lua)

-- Colors (0-255 RGBA)
Config.Colors = {
    background = { 10, 10, 14, 200 },
    accent     = { 0, 174, 102, 255 },  -- Saudi green
    text       = { 245, 245, 245, 255 },
    money      = { 0, 200, 120, 255 },
    health     = { 46, 204, 113, 255 },
    armor      = { 52, 152, 219, 255 },
    mic        = { 241, 196, 15, 255 },
}

-- Show/hide switches
Config.ShowID = true
Config.ShowDate = true
Config.ShowClock = true
Config.ShowMoney = true
Config.ShowName = true
Config.ShowHealth = true
Config.ShowArmor = true
Config.ShowMic = true
Config.ShowLocation = true
