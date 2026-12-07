fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'saudi_hud'
author 'EnderDevelopment'
description 'Saudi Arabia HUD: ID, Arabic date/time, money, health, armor, mic volume on the minimap and a bottom-map status bar with icon, money and location.'
version '1.0.0'

shared_script 'config.lua'

client_scripts {
    'client/main.lua',
    'client/minimap.lua',
    'client/voice.lua',
}

server_scripts {
    'server/main.lua',
}
