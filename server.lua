local QBCore = exports['qb-core']:GetCoreObject()
local personalPrefixes = {} -- every personal stash id is prefix .. citizenid
local sharedCoords = {}     -- positions of all personal stashes with shared = true

local function getPrefix(stash)
    return (stash.shared and 'Personal' or stash.id) .. '_'
end

for _, stash in pairs(Config.Depolar) do
    if stash.personal then
        personalPrefixes[getPrefix(stash)] = true
        if stash.shared then sharedCoords[#sharedCoords + 1] = stash.coords end
    end
end

-- ox_inventory checks the groups and the distance on the server
local function registerStashes()
    for _, stash in pairs(Config.Depolar) do
        if not stash.personal then
            exports.ox_inventory:RegisterStash(stash.id, stash.label, stash.slots, stash.weight, false, GetStashGroups(stash), stash.coords)
        end
    end
end

local function isPersonalStash(id)
    for prefix in pairs(personalPrefixes) do
        if id:sub(1, #prefix) == prefix then return true end
    end
    return false
end

-- Only the owner can open a personal stash
local function registerHook()
    exports.ox_inventory:registerHook('openInventory', function(payload)
        local id = tostring(payload.inventoryId)
        if not isPersonalStash(id) then return true end

        local player = QBCore.Functions.GetPlayer(payload.source)
        if not player then return false end

        for prefix in pairs(personalPrefixes) do
            if id == prefix .. player.PlayerData.citizenid then return true end
        end
        return false
    end, { typeFilter = { stash = true } })
end

CreateThread(function()
    registerStashes()
    registerHook()
end)

RegisterNetEvent('atomik-ox-stashes:server:openPersonal', function(index)
    local src = source
    local stash = Config.Depolar[index]
    local player = QBCore.Functions.GetPlayer(src)
    if not player or not stash or not stash.personal then return end

    if not HasStashAccess(stash, player.PlayerData) then
        return TriggerClientEvent('QBCore:Notify', src, L('no_access'), 'error')
    end

    -- The id is made on the server, so a player cannot ask for the stash of someone else
    local id = getPrefix(stash) .. player.PlayerData.citizenid

    exports.ox_inventory:RegisterStash(id, stash.label, stash.slots, stash.weight, false, nil, stash.shared and sharedCoords or stash.coords)
    TriggerClientEvent('ox_inventory:openInventory', src, 'stash', id)
end)

-- Ids of the stashes that belong to a job or a gang
-- exports['atomik-ox-stashes']:GetGroupStashes('job', 'police') -> { 'police_stash', ... }
exports('GetGroupStashes', function(groupType, groupName)
    local ids = {}
    for _, stash in pairs(Config.Depolar) do
        if not stash.personal then
            local field = groupType == 'gang' and { gangs = stash.gangs } or { jobs = stash.jobs }
            local groups = GetStashGroups(field)
            if groups and groups[groupName] then ids[#ids + 1] = stash.id end
        end
    end
    return ids
end)
