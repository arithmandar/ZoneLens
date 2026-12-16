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

local FISHING_SKILL_LINE = 356

-- Returns the player's Fishing skill including pole, lure and gear bonuses,
-- or nil if the character has not learned Fishing.
local function GetFishingSkill()
    if GetProfessions and GetProfessionInfo then
        local fishing = select(4, GetProfessions())
        if fishing then
            local _, _, rank, _, _, _, skillLine, modifier = GetProfessionInfo(fishing)
            if rank and (skillLine == nil or skillLine == FISHING_SKILL_LINE) then
                return rank + (modifier or 0)
            end
        end
    end

    if GetNumSkillLines and GetSkillLineInfo then
        local fishingName = PROFESSIONS_FISHING or addon.L.FISHING
        for index = 1, GetNumSkillLines() do
            local name, isHeader, _, rank, _, modifier = GetSkillLineInfo(index)
            if not isHeader and name == fishingName then
                return rank + (modifier or 0)
            end
        end
    end
end

local function ColorFishing(required, skill)
    if not skill then
        return tostring(required)
    end
    return string.format(skill >= required and "|cff40c040%d|r" or "|cffff2020%d|r", required)
end

local function FishingLine(fishing)
    local skill = GetFishingSkill()
    local line = (PROFESSIONS_FISHING or addon.L.FISHING) .. " "
        .. ColorFishing(fishing[1], skill) .. "-" .. ColorFishing(fishing[2], skill)
    if fishing[3] then
        line = line .. addon.L.HARDER_WATERS:format(ColorFishing(fishing[3], skill))
    end
    return line
end

local function InitializeMap()
    local map = WorldMapFrame
    local tooltip = CreateFrame("GameTooltip", "ZoneLensTooltip", map, "GameTooltipTemplate")
    local updater = CreateFrame("Frame", nil, map)
    local elapsedSinceUpdate = 0

    updater:SetScript("OnUpdate", function(_, elapsed)
        elapsedSinceUpdate = elapsedSinceUpdate + elapsed
        if elapsedSinceUpdate < 0.1 then
            return
        end
        elapsedSinceUpdate = 0

        if not map:IsCanvasMouseFocus() or not map:GetMapID() then
            tooltip:Hide()
            return
        end

        local x, y = map:GetNormalizedCursorPosition()
        local info = C_Map.GetMapInfoAtPosition(map:GetMapID(), x, y)
        if not info or info.mapType ~= Enum.UIMapType.Zone then
            tooltip:Hide()
            return
        end

        local minimum, maximum = GetLevels(info.mapID)
        local fishing = addon.zoneFishing[info.mapID]
        if not minimum and not fishing then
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
        if fishing then
            tooltip:AddLine(FishingLine(fishing), 1, 0.82, 0)
        end
        tooltip:Show()
    end)

    map:HookScript("OnHide", function()
        tooltip:Hide()
    end)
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
