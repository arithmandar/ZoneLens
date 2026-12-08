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
        if not minimum then
            tooltip:Hide()
            return
        end

        tooltip:SetOwner(map, "ANCHOR_CURSOR")
        tooltip:SetText(info.name)
        local levels = ColorLevel(minimum)
        if minimum ~= maximum then
            levels = levels .. "-" .. ColorLevel(maximum)
        end
        tooltip:AddLine(LEVEL .. " " .. levels, 1, 0.82, 0)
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
