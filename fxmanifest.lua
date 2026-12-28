fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'atomik-ox-stashes'
author 'Atomik'
description 'Config based stashes for ox_inventory and QBCore'
version '2.0.0'

shared_scripts {
    'config.lua',
    'locales.lua',
}

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    '/onesync',
    'qb-core',
    'ox_inventory',
    'ox_target',
}
