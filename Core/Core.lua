local _, addon = ...

local function GetLevels(mapID)
    if C_Map.GetMapLevels then
        local minimum, maximum = C_Map.GetMapLevels(mapID)
        if minimum and maximum and minimum > 0 and maximum >= minimum then
            return minimum, maximum
        end
    end

    local range = addon.zoneLevels[mapID]
    if range then
        return range[1], range[2]
    end
end

local function ColorLevel(level)
    local color = GetQuestDifficultyColor(level)
    return string.format("|cff%02x%02x%02x%d|r",
        math.floor(color.r * 255 + 0.5),
        math.floor(color.g * 255 + 0.5),
        math.floor(color.b * 255 + 0.5),
        level)
end

-- Skinning needs 1 skill up to level 10, 10 per level to 20, then 5 per level.
local function SkinningSkill(level)
    if level <= 10 then
        return 1
    elseif level <= 20 then
        return (level - 10) * 10
    end
    return level * 5
end

-- Gathering professions in tooltip order. `ranges` returns the zone's
-- { lowest, highest[, harder waters] } skill values, or nil.
local gathering = {
    {
        key = "HERBALISM", skillLine = 182,
        ranges = function(mapID) return addon.zoneHerbalism[mapID] end,
    },
    {
        key = "MINING", skillLine = 186,
        ranges = function(mapID) return addon.zoneMining[mapID] end,
    },
    {
        key = "SKINNING", skillLine = 393,
        ranges = function(_, minimum, maximum)
            if minimum then
                return { SkinningSkill(minimum), SkinningSkill(maximum) }
            end
        end,
    },
    {
        key = "FISHING", skillLine = 356,
        ranges = function(mapID) return addon.zoneFishing[mapID] end,
    },
}

-- Returns the player's gathering skills by skill line, including bonuses
-- from tools, lures and gear. Professions the character lacks are absent.
local function GetGatheringSkills()
    local skills = {}
    if GetProfessions and GetProfessionInfo then
        for _, index in pairs({ GetProfessions() }) do
            local _, _, rank, _, _, _, skillLine, modifier = GetProfessionInfo(index)
            if rank and skillLine then
                skills[skillLine] = rank + (modifier or 0)
            end
        end
    end

    if not next(skills) and GetNumSkillLines and GetSkillLineInfo then
        local byName = {}
        for _, profession in ipairs(gathering) do
            byName[addon.L[profession.key]] = profession.skillLine
        end
        for index = 1, GetNumSkillLines() do
            local name, isHeader, _, rank, _, modifier = GetSkillLineInfo(index)
            if not isHeader and byName[name] then
                skills[byName[name]] = rank + (modifier or 0)
            end
        end
    end
    return skills
end

local function ColorSkill(required, skill)
    if not skill then
        return tostring(required)
    end
    return string.format(skill >= required and "|cff40c040%d|r" or "|cffff2020%d|r", required)
end

local function GatheringLine(label, ranges, skill)
    local line = label .. " " .. ColorSkill(ranges[1], skill)
    if ranges[2] ~= ranges[1] then
        line = line .. "-" .. ColorSkill(ranges[2], skill)
    end
    if ranges[3] then
        line = line .. addon.L.HARDER_WATERS:format(ColorSkill(ranges[3], skill))
    end
    return line
end

local function InitializeMap()
    local map = WorldMapFrame
    local tooltip = CreateFrame("GameTooltip", "ZoneLensTooltip", map, "GameTooltipTemplate")
    local updater = CreateFrame("Frame", nil, map)
    local elapsedSinceUpdate = 0
    local hoveredMapID, hoveredZoneID, tooltipDeadline

    local function ResetTooltip()
        hoveredMapID, hoveredZoneID, tooltipDeadline = nil, nil, nil
        tooltip:Hide()
    end

    updater:SetScript("OnUpdate", function(_, elapsed)
        elapsedSinceUpdate = elapsedSinceUpdate + elapsed
        if elapsedSinceUpdate < 0.1 then
            return
        end
        elapsedSinceUpdate = 0

        local mapID = map:GetMapID()
        if not map:IsCanvasMouseFocus() or not mapID then
            ResetTooltip()
            return
        end

        local x, y = map:GetNormalizedCursorPosition()
        local info = C_Map.GetMapInfoAtPosition(mapID, x, y)
        if not info or info.mapType ~= Enum.UIMapType.Zone then
            ResetTooltip()
            return
        end

        local minimum, maximum = GetLevels(info.mapID)
        local lines = {}
        local skills
        for _, profession in ipairs(gathering) do
            local ranges = addon.db.professions[profession.key]
                and profession.ranges(info.mapID, minimum, maximum)
            if ranges then
                skills = skills or GetGatheringSkills()
                lines[#lines + 1] = GatheringLine(addon.L[profession.key], ranges,
                    skills[profession.skillLine])
            end
        end
        if not minimum and #lines == 0 then
            ResetTooltip()
            return
        end

        if hoveredMapID ~= mapID or hoveredZoneID ~= info.mapID then
            hoveredMapID, hoveredZoneID = mapID, info.mapID
            local mapInfo = C_Map.GetMapInfo(mapID)
            tooltipDeadline = mapInfo and mapInfo.mapType == Enum.UIMapType.Zone
                and GetTime() + addon.db.tooltipDuration or nil
        end
        if tooltipDeadline and GetTime() >= tooltipDeadline then
            tooltip:Hide()
            return
        end

        tooltip:SetOwner(map, "ANCHOR_CURSOR")
        tooltip:SetText(info.name)
        if minimum then
            local levels = ColorLevel(minimum)
            if minimum ~= maximum then
                levels = levels .. "-" .. ColorLevel(maximum)
            end
            tooltip:AddLine(LEVEL .. " " .. levels, 1, 0.82, 0)
        end
        for _, line in ipairs(lines) do
            tooltip:AddLine(line, 1, 0.82, 0)
        end
        tooltip:Show()
    end)

    map:HookScript("OnHide", ResetTooltip)
end

if WorldMapFrame then
    InitializeMap()
else
    local loader = CreateFrame("Frame")
    loader:RegisterEvent("ADDON_LOADED")
    loader:SetScript("OnEvent", function(self, _, name)
        if name == "Blizzard_WorldMap" then
            self:UnregisterEvent("ADDON_LOADED")
            InitializeMap()
        end
    end)
end
