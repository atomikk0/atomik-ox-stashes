local QBCore = exports['qb-core']:GetCoreObject()
local zones = {}

local function openStash(index)
    local stash = Config.Depolar[index]

    if not HasStashAccess(stash, QBCore.Functions.GetPlayerData()) then
        return QBCore.Functions.Notify(L('no_access'), 'error')
    end

    if stash.personal then
        TriggerServerEvent('atomik-ox-stashes:server:openPersonal', index)
    else
        exports.ox_inventory:openInventory('stash', stash.id)
    end
end

CreateThread(function()
    for index, stash in pairs(Config.Depolar) do
        zones[#zones + 1] = exports.ox_target:addSphereZone({
            coords = stash.coords,
            radius = 0.6,
            options = {
                {
                    name = 'atomik_stash_' .. stash.id,
                    icon = stash.personal and 'fas fa-user-lock' or 'fas fa-box-archive',
                    label = stash.label,
                    distance = Config.Distance,
                    onSelect = function()
                        openStash(index)
                    end,
                },
            },
        })
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() or GetResourceState('ox_target') ~= 'started' then return end
    for _, zone in ipairs(zones) do
        exports.ox_target:removeZone(zone)
    end
end)
