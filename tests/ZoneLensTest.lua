local function newFrame()
    local frame = { scripts = {}, shown = false }
    function frame:SetScript(name, callback) self.scripts[name] = callback end
    function frame:HookScript(name, callback) self.scripts[name] = callback end
    function frame:RegisterEvent(name) self.registeredEvent = name end
    function frame:UnregisterEvent(name)
        assert(self.registeredEvent == name)
        self.registeredEvent = nil
    end
    function frame:SetOwner(owner, anchor) self.owner, self.anchor = owner, anchor end
    function frame:SetText(text) self.title, self.lines, self.line = text, {}, nil end
    function frame:AddLine(text)
        self.lines[#self.lines + 1] = text
        self.line = self.line or text
    end
    function frame:Show() self.shown = true end
    function frame:Hide() self.shown = false end
    return frame
end

local frames = {}
function CreateFrame(kind, name, parent, template)
    local frame = newFrame()
    frame.kind, frame.name, frame.parent, frame.template = kind, name, parent, template
    frames[#frames + 1] = frame
    return frame
end

Enum = { UIMapType = { Zone = 3, Continent = 2 } }
LEVEL = "Level"
local playerLevel = 40
function GetQuestDifficultyColor(level)
    if level < playerLevel then
        return { r = 0.5, g = 0.5, b = 0.5 }
    elseif level > playerLevel then
        return { r = 1, g = 0, b = 0 }
    end
    return { r = 1, g = 1, b = 0 }
end

-- Fishing skill mocks; nil means the character has not learned Fishing.
local fishingRank, fishingModifier
function GetProfessions()
    if fishingRank then
        return nil, nil, nil, 4, nil
    end
end
function GetProfessionInfo(index)
    assert(index == 4)
    return "Fishing", 136245, fishingRank, 300, 0, 0, 356, fishingModifier
end

local hovered, clientMin, clientMax
C_Map = {
    GetMapInfoAtPosition = function(mapID, x, y)
        assert(mapID == 12 and x == 0.25 and y == 0.75)
        return hovered
    end,
    GetMapLevels = function() return clientMin, clientMax end,
}

local map = newFrame()
map.focused = true
function map:IsCanvasMouseFocus() return self.focused end
function map:GetMapID() return self.mapID end
function map:GetNormalizedCursorPosition() return 0.25, 0.75 end
map.mapID = 12

local addon = {}
assert(loadfile("Core/Locales.lua"))("ZoneLens", addon)
assert(loadfile("Core/Data.lua"))("ZoneLens", addon)

-- Exercise the load-on-demand path and make sure unrelated loads do nothing.
WorldMapFrame = nil
assert(loadfile("Core/Core.lua"))("ZoneLens", addon)
local loader = frames[1]
loader.scripts.OnEvent(loader, "ADDON_LOADED", "OtherAddon")
assert(#frames == 1 and loader.registeredEvent == "ADDON_LOADED")
WorldMapFrame = map
loader.scripts.OnEvent(loader, "ADDON_LOADED", "Blizzard_WorldMap")
assert(not loader.registeredEvent and #frames == 3)

local tooltip, updater = frames[2], frames[3]
assert(tooltip.parent == map and tooltip.template == "GameTooltipTemplate")
local function tick()
    updater.scripts.OnUpdate(updater, 0.1)
end

hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
clientMin, clientMax = 0, 0
tick()
assert(tooltip.shown and tooltip.title == "Elwynn Forest" and tooltip.line == "Level |cff8080801|r-|cff80808010|r")
assert(tooltip.owner == map and tooltip.anchor == "ANCHOR_CURSOR")
assert(tooltip.lines[2] == "Fishing 1-25")

-- Fishing values are colored against the player's effective skill.
fishingRank, fishingModifier = 20, 5
tick()
assert(tooltip.lines[2] == "Fishing |cff40c0401|r-|cff40c04025|r")
fishingModifier = 0
tick()
assert(tooltip.lines[2] == "Fishing |cff40c0401|r-|cffff202025|r")

hovered = { mapID = 1447, mapType = 3, name = "Azshara" }
fishingRank, fishingModifier = 250, 50
tick()
assert(tooltip.lines[2] == "Fishing |cff40c040205|r-|cff40c040300|r (some waters: |cffff2020425|r)")
fishingRank, fishingModifier = nil, nil
tick()
assert(tooltip.lines[2] == "Fishing 205-300 (some waters: 425)")

-- Cities have no level range but still show their fishing requirement.
hovered = { mapID = 1453, mapType = 3, name = "Stormwind City" }
tick()
assert(tooltip.shown and #tooltip.lines == 1 and tooltip.line == "Fishing 1-75")

hovered = { mapID = 2548, mapType = 3, name = "Riverglades" }
tick()
assert(tooltip.shown and tooltip.title == "Riverglades" and tooltip.line == "Level |cff80808035|r-|cffff000045|r")
assert(#tooltip.lines == 1)

playerLevel = 35
tick()
assert(tooltip.line == "Level |cffffff0035|r-|cffff000045|r")
playerLevel = 40

clientMin, clientMax = 36, 44
tick()
assert(tooltip.line == "Level |cff80808036|r-|cffff000044|r")
clientMin, clientMax = 60, 60
tick()
assert(tooltip.line == "Level |cffff000060|r")
clientMin, clientMax = 50, 20
tick()
assert(tooltip.line == "Level |cff80808035|r-|cffff000045|r")

clientMin, clientMax = 0, 0
hovered = { mapID = 99999, mapType = 3, name = "Unknown" }
tick()
assert(not tooltip.shown)
hovered = { mapID = 1429, mapType = 2, name = "Continent" }
tick()
assert(not tooltip.shown)
hovered = nil
tick()
assert(not tooltip.shown)

hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
tick()
assert(tooltip.shown)
map.focused = false
tick()
assert(not tooltip.shown)
map.focused = true
tick()
map.scripts.OnHide(map)
assert(not tooltip.shown)

map.mapID = nil
tick()
assert(not tooltip.shown)

-- Also cover initialization when Blizzard's map was already loaded.
frames = {}
map.mapID = 12
C_Map.GetMapLevels = nil
assert(loadfile("Core/Core.lua"))("ZoneLens", addon)
assert(#frames == 2)
tooltip, updater = frames[1], frames[2]
tick()
assert(tooltip.shown and tooltip.line == "Level |cff8080801|r-|cff80808010|r")

print("ZoneLens tests passed")
