Config = {}

Config.Locale = 'en'    -- 'en' or 'tr', see locales.lua
Config.Distance = 1.8   -- how close a player must be to use a stash

--[[
    id        unique name of the stash. Changing it later opens a new, empty stash
    label     name shown in the inventory
    slots     number of slots
    weight    maximum weight in grams
    personal  true: every character has their own storage here
    shared    personal stashes only. All stashes with shared = true open the same storage
    jobs      false, a job name, or a list with the lowest grade: { police = 2, ambulance = 0 }
    gangs     false, a gang name, or a list with the lowest grade: { ballas = 1 }
    minGrade  lowest grade when jobs or gangs is a name. Default: 0
    coords    position of the stash
]]
Config.Depolar = {
    {
        id = 'public_stash',
        label = 'Public Stash',
        slots = 50,
        weight = 100000,
        personal = false,
        shared = false,
        jobs = false,
        gangs = false,
        coords = vector3(319.41, -234.45, 54.03),
    },
    {
        id = 'personal_stash',
        label = 'Personal Stash',
        slots = 50,
        weight = 100000,
        personal = true,
        shared = false,
        jobs = false,
        gangs = false,
        coords = vector3(318.90, -237.32, 54.03),
    },
    {
        id = 'ems_stash',
        label = 'EMS Stash',
        slots = 75,
        weight = 500000,
        personal = false,
        shared = false,
        jobs = 'ambulance',
        gangs = false,
        minGrade = 1,
        coords = vector3(317.69, -239.11, 54.02),
    },
    {
        id = 'ballas_stash',
        label = 'Ballas Stash',
        slots = 75,
        weight = 500000,
        personal = false,
        shared = false,
        jobs = false,
        gangs = { ballas = 0 },
        coords = vector3(316.30, -242.98, 54.03),
    },
}
