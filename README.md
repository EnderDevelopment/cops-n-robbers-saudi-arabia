# Cops 'N Robbers: Saudi Arabia — FiveM HUD Resource

Cops 'N Robbers: Saudi Arabia is a FiveM resource (saudi_hud) that adds a Saudi-style HUD to your GTA V roleplay server. It displays a player's server ID and name, an Arabic date with optional Hijri calendar support, an Arabic clock with AM/PM (ص/م) in the Saudi timezone, cash and bank money, and a location readout showing the street or zone the player is currently in. Around the minimap it draws a rectangular frame, and a status panel below the minimap shows the player's health bar, armor bar, and microphone voice level with a live talking indicator. All digits are rendered in Arabic numerals, and every element can be toggled or recolored from a single config file.

## Install

1. Download or clone the resource and place the `saudi_hud` folder into your server's `resources` directory (for example `resources/[standalone]/saudi_hud`).
2. Open `config.lua` and adjust the settings: timezone offset (default UTC+3), Hijri calendar on/off, starting cash and bank money, colors, refresh interval, and the show/hide switches for each HUD element.
3. Add `ensure saudi_hud` to your `server.cfg`.
4. Restart the server or run `refresh` followed by `ensure saudi_hud` in the server console.

## Use

1. Join the server. On first join a welcome notification appears showing your server ID, name, and starting money.
2. The HUD appears automatically: ID, name, Arabic date, clock, cash and bank money, and current location are shown; the minimap becomes rectangular with a surrounding frame; health, armor, and mic bars appear below the minimap.
3. Press F9 (configurable via FiveM key mappings) or run the `/voicelevel` command to cycle the microphone volume level between whisper, normal, and shout. If pma-voice is installed, the proximity is adjusted automatically.
4. Other resources can read or modify player data through the exports: `exports.saudi_hud:getHudData()` and `exports.saudi_hud:toArabicDigits(str)` on the client, and `exports.saudi_hud:getPlayerData(src)`, `exports.saudi_hud:addMoney(src, amount, toBank)` on the server.
5. Money can be changed at runtime through the `saudi_hud:addMoney` and `saudi_hud:setMoney` events, or replaced with your own framework bridge if desired.

---

More FiveM resource projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/7e26779f-c15b-4677-abb5-5de728563d1f?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=7e26779f-c15b-4677-abb5-5de728563d1f
