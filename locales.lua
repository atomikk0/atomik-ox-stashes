local Locales = {
    en = {
        no_access = 'You do not have access to this stash.',
    },
    tr = {
        no_access = 'Bu depoyu açma iznin yok.',
    },
}

function L(key)
    return (Locales[Config.Locale] or Locales.en)[key] or key
end

-- Turns the jobs and gangs of a stash into { name = lowest grade }, or nil when everyone can open it
function GetStashGroups(stash)
    local groups = {}
    for _, field in ipairs({ stash.jobs or false, stash.gangs or false }) do
        if type(field) == 'string' and field ~= '' then
            groups[field] = stash.minGrade or 0
        elseif type(field) == 'table' then
            for name, grade in pairs(field) do
                if type(name) == 'number' then name, grade = grade, stash.minGrade or 0 end
                groups[name] = grade
            end
        end
    end
    return next(groups) and groups or nil
end

function HasStashAccess(stash, playerData)
    local groups = GetStashGroups(stash)
    if not groups then return true end
    for _, group in ipairs({ playerData.job or {}, playerData.gang or {} }) do
        local lowest = group.name and groups[group.name]
        local grade = type(group.grade) == 'table' and group.grade.level or group.grade
        if lowest and (tonumber(grade) or 0) >= lowest then return true end
    end
    return false
end
