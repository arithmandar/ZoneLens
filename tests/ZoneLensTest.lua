local function newFrame()
    local frame = { scripts = {}, shown = false }
    function frame:SetScript(name, callback) self.scripts[name] = callback end
    function frame:HookScript(name, callback) self.scripts[name] = callback end
    function frame:SetPoint(...) self.point = { ... } end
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
    function frame:CreateFontString()
        return newFrame()
    end
    function frame:SetMinMaxValues(minimum, maximum) self.minimum, self.maximum = minimum, maximum end
    function frame:SetSize(width, height) self.width, self.height = width, height end
    function frame:SetChecked(value) self.checked = value end
    function frame:GetChecked() return self.checked end
    function frame:SetValueStep(step) self.step = step end
    function frame:SetObeyStepOnDrag(value) self.obeyStepOnDrag = value end
    function frame:SetValue(value)
        value = math.max(self.minimum or value, math.min(self.maximum or value, value))
        self.value = value
        if self.scripts.OnValueChanged then
            self.scripts.OnValueChanged(self, value)
        end
    end
    function frame:GetValue() return self.value end
    frames[#frames + 1] = frame
    return frame
end

local optionCategories = {}
function InterfaceOptions_AddCategory(panel)
    optionCategories[#optionCategories + 1] = panel
end
Settings = {
    RegisterCanvasLayoutCategory = function(panel, name)
        local category = { panel = panel, name = name }
        optionCategories[#optionCategories + 1] = category
        return category
    end,
    RegisterAddOnCategory = function(category)
        category.registered = true
    end,
}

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

-- Profession mocks: skill line -> { rank, modifier }. Missing means unlearned.
local professions = {}
local professionOrder = { 182, 186, 393, 356 }
function GetProfessions()
    local indexes = {}
    for slot, skillLine in ipairs(professionOrder) do
        if professions[skillLine] then
            indexes[#indexes + 1] = slot
        end
    end
    -- Mimic the real API, which returns nil for empty slots.
    return indexes[1], indexes[2], nil, indexes[3], indexes[4]
end
function GetProfessionInfo(slot)
    local skillLine = professionOrder[slot]
    local info = professions[skillLine]
    return "Profession", 136245, info[1], 300, 0, 0, skillLine, info[2]
end

local hovered, clientMin, clientMax
local now = 0
function GetTime() return now end
local mapTypes = { [12] = 2, [1429] = 3, [1433] = 3 }
C_Map = {
    GetMapInfo = function(mapID) return { mapType = mapTypes[mapID] } end,
    GetMapInfoAtPosition = function(mapID, x, y)
        assert(mapTypes[mapID] and x == 0.25 and y == 0.75)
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

local localeFiles = {}
local localeManifestLoaded = false
for line in io.lines("ZoneLens.toc") do
    if line == "Locales\\Locales.xml" then
        localeManifestLoaded = true
    elseif line == "Core\\Core.lua" then
        assert(localeManifestLoaded)
    end
end
assert(localeManifestLoaded)
local separator = package.config:sub(1, 1)
for line in io.lines("Locales" .. separator .. "Locales.xml") do
    local file = line:match('<Script%s+file="([^"]+)"%s*/>')
    if file then
        localeFiles[#localeFiles + 1] = "Locales" .. separator .. file
    end
end

local function loadLocales(locale)
    if locale then
        GetLocale = function() return locale end
    else
        GetLocale = nil
    end
    local localizedAddon = {}
    for _, file in ipairs(localeFiles) do
        assert(loadfile(file))("ZoneLens", localizedAddon)
    end
    return localizedAddon
end

local fishingNames = {
    enUS = "Fishing", deDE = "Angeln", esES = "Pesca", esMX = "Pesca",
    frFR = "Pêche", itIT = "Pesca", koKR = "낚시", ptBR = "Pesca",
    ruRU = "Рыбная ловля", zhCN = "钓鱼", zhTW = "釣魚",
}
local tooltipDurationLabels = {
    enUS = "Tooltip display duration (seconds)",
    deDE = "Anzeigedauer des Tooltips (Sekunden)",
    esES = "Duración del tooltip (segundos)",
    esMX = "Duración del tooltip (segundos)",
    frFR = "Durée d'affichage de l'infobulle (secondes)",
    itIT = "Durata di visualizzazione del tooltip (secondi)",
    koKR = "툴팁 표시 시간(초)",
    ptBR = "Duração de exibição da dica (segundos)",
    ruRU = "Время отображения подсказки (секунды)",
    zhCN = "提示框显示时长（秒）",
    zhTW = "提示框顯示時間（秒）",
}
for locale, fishing in pairs(fishingNames) do
    local localizedAddon = loadLocales(locale)
    assert(localizedAddon.L.FISHING == fishing, locale)
    assert(localizedAddon.L.TOOLTIP_DURATION == tooltipDurationLabels[locale], locale)
    if locale ~= "enUS" then
        assert(rawget(localizedAddon.L, "SHOW_GATHERING_SKILLS"), locale)
    else
        assert(localizedAddon.L.SHOW_GATHERING_SKILLS == "Show gathering skills")
    end
    assert(localizedAddon.L.HARDER_WATERS:format("300"):find("300", 1, true), locale)
    localizedAddon.L.FISHING = nil
    assert(localizedAddon.L.FISHING == "Fishing", locale)
end
assert(loadLocales("unknown").L.FISHING == "Fishing")
assert(loadLocales("unknown").L.TOOLTIP_DURATION == "Tooltip display duration (seconds)")
local addon = loadLocales()
assert(loadfile("Core/Data.lua"))("ZoneLens", addon)
assert(loadfile("Core/Options.lua"))("ZoneLens", addon)
assert(addon.db.tooltipDuration == 2)
assert(#optionCategories == 1 and optionCategories[1].name == "Zone Lens"
    and optionCategories[1].registered)
local durationSlider = frames[2]
assert(durationSlider.minimum == 1 and durationSlider.maximum == 5 and durationSlider.step == 1)
assert(durationSlider:GetValue() == 2)
local professionKeys = { "HERBALISM", "MINING", "SKINNING", "FISHING" }
local professionCheckboxes = { frames[3], frames[4], frames[5], frames[6] }
for index, key in ipairs(professionKeys) do
    assert(addon.db.professions[key] == true and professionCheckboxes[index]:GetChecked())
end
local function setProfession(index, enabled)
    local checkbox = professionCheckboxes[index]
    checkbox:SetChecked(enabled)
    checkbox.scripts.OnClick(checkbox)
end

-- Exercise the load-on-demand path and make sure unrelated loads do nothing.
WorldMapFrame = nil
local frameOffset = #frames
assert(loadfile("Core/Core.lua"))("ZoneLens", addon)
local loader = frames[frameOffset + 1]
loader.scripts.OnEvent(loader, "ADDON_LOADED", "OtherAddon")
assert(#frames == frameOffset + 1 and loader.registeredEvent == "ADDON_LOADED")
WorldMapFrame = map
loader.scripts.OnEvent(loader, "ADDON_LOADED", "Blizzard_WorldMap")
assert(not loader.registeredEvent and #frames == frameOffset + 3)

local tooltip, updater = frames[frameOffset + 2], frames[frameOffset + 3]
assert(tooltip.parent == map and tooltip.template == "GameTooltipTemplate")
local function tick(elapsed)
    elapsed = elapsed or 0.1
    now = now + elapsed
    updater.scripts.OnUpdate(updater, elapsed)
end

hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
clientMin, clientMax = 0, 0
tick()
assert(tooltip.shown and tooltip.title == "Elwynn Forest" and tooltip.line == "Level |cff8080801|r-|cff80808010|r")
assert(tooltip.owner == map and tooltip.anchor == "ANCHOR_CURSOR")
assert(#tooltip.lines == 5)
assert(tooltip.lines[2] == "Herbalism 1-15")
assert(tooltip.lines[3] == "Mining 1")
assert(tooltip.lines[4] == "Skinning 1")
assert(tooltip.lines[5] == "Fishing 1-25")

-- Each checkbox independently controls its line without hiding the zone level.
for index, key in ipairs(professionKeys) do
    setProfession(index, false)
    tick()
    assert(addon.db.professions[key] == false and #tooltip.lines == 4)
    assert(tooltip.line == "Level |cff8080801|r-|cff80808010|r")
    for _, line in ipairs(tooltip.lines) do
        assert(not line:find(addon.L[key], 1, true), key)
    end
    setProfession(index, true)
    tick()
    assert(addon.db.professions[key] == true and #tooltip.lines == 5)
end
for index in ipairs(professionKeys) do
    setProfession(index, false)
end
tick()
assert(tooltip.shown and #tooltip.lines == 1 and tooltip.line == "Level |cff8080801|r-|cff80808010|r")
hovered = { mapID = 1453, mapType = 3, name = "Stormwind City" }
tick()
assert(not tooltip.shown)
setProfession(4, true)
tick()
assert(tooltip.shown and tooltip.line == "Fishing 1-75")
for index in ipairs(professionKeys) do
    setProfession(index, true)
end
hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
tick()

-- Values are colored against the player's effective skill.
professions[356] = { 20, 5 }
professions[182] = { 10, 0 }
tick()
assert(tooltip.lines[2] == "Herbalism |cff40c0401|r-|cffff202015|r")
assert(tooltip.lines[3] == "Mining 1")
assert(tooltip.lines[5] == "Fishing |cff40c0401|r-|cff40c04025|r")
professions[356] = { 20, 0 }
tick()
assert(tooltip.lines[5] == "Fishing |cff40c0401|r-|cffff202025|r")

-- Skinning follows the zone's level range.
hovered = { mapID = 1434, mapType = 3, name = "Stranglethorn Vale" }
professions[393] = { 160, 10 }
tick()
assert(tooltip.lines[4] == "Skinning |cff40c040150|r-|cffff2020225|r")
assert(tooltip.lines[5] == "Fishing |cffff2020130|r-|cffff2020225|r (some waters: |cffff2020300|r)")
hovered = { mapID = 1433, mapType = 3, name = "Redridge Mountains" }
tick()
assert(tooltip.lines[4] == "Skinning |cff40c04050|r-|cff40c040125|r")

hovered = { mapID = 1447, mapType = 3, name = "Azshara" }
professions = { [356] = { 250, 50 } }
tick()
assert(tooltip.lines[5] == "Fishing |cff40c040205|r-|cff40c040300|r (some waters: |cffff2020425|r)")
professions = {}
tick()
assert(tooltip.lines[5] == "Fishing 205-300 (some waters: 425)")

-- Without GetProfessions, skills come from the skill line list.
local savedGetProfessions = GetProfessions
GetProfessions = nil
function GetNumSkillLines() return 2 end
function GetSkillLineInfo(index)
    if index == 1 then
        return "Secondary Skills", true
    end
    return "Fishing", false, false, 300, 0, 25
end
tick()
assert(tooltip.lines[5] == "Fishing |cff40c040205|r-|cff40c040300|r (some waters: |cffff2020425|r)")
GetProfessions, GetNumSkillLines, GetSkillLineInfo = savedGetProfessions, nil, nil

-- Cities have no level range but still show their fishing requirement.
hovered = { mapID = 1453, mapType = 3, name = "Stormwind City" }
tick()
assert(tooltip.shown and #tooltip.lines == 1 and tooltip.line == "Fishing 1-75")

hovered = { mapID = 2548, mapType = 3, name = "Riverglades" }
tick()
assert(tooltip.shown and tooltip.title == "Riverglades" and tooltip.line == "Level |cff80808035|r-|cffff000045|r")
assert(#tooltip.lines == 5)
assert(tooltip.lines[2] == "Herbalism 85-185")
assert(tooltip.lines[3] == "Mining 65-175")
assert(tooltip.lines[4] == "Skinning 175-225")
assert(tooltip.lines[5] == "Fishing 130-225")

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

-- Zone maps hide the tooltip after the configured duration, until the hover changes.
map.mapID = 1429
tick()
assert(tooltip.shown)
tick(1.9)
assert(tooltip.shown)
tick(0.2)
assert(not tooltip.shown)
tick(1)
assert(not tooltip.shown)

durationSlider:SetValue(5)
hovered = { mapID = 1433, mapType = 3, name = "Redridge Mountains" }
tick()
assert(tooltip.shown and addon.db.tooltipDuration == 5)
tick(4.9)
assert(tooltip.shown)
tick(0.2)
assert(not tooltip.shown)

durationSlider:SetValue(1)
hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
tick()
assert(tooltip.shown and addon.db.tooltipDuration == 1)
tick(1.2)
assert(not tooltip.shown)

map.focused = false
tick()
map.focused = true
tick()
assert(tooltip.shown)
tick(1.2)
assert(not tooltip.shown)
hovered = { mapID = 1433, mapType = 3, name = "Redridge Mountains" }
tick()
assert(tooltip.shown)
tick(1.2)
assert(not tooltip.shown)
map.mapID = 1433
tick()
assert(tooltip.shown)
tick(1.2)
assert(not tooltip.shown)
map.scripts.OnHide(map)
tick()
assert(tooltip.shown)

-- Continent map hovers remain visible regardless of duration.
map.mapID = 12
tick()
assert(tooltip.shown)
tick(10)
assert(tooltip.shown)

-- Also cover initialization when Blizzard's map was already loaded.
frames = {}
map.mapID = 12
hovered = { mapID = 1429, mapType = 3, name = "Elwynn Forest" }
C_Map.GetMapLevels = nil
assert(loadfile("Core/Core.lua"))("ZoneLens", addon)
assert(#frames == 2)
tooltip, updater = frames[1], frames[2]
tick()
assert(tooltip.shown and tooltip.line == "Level |cff8080801|r-|cff80808010|r")

-- Reloading options preserves saved choices and fills in missing defaults.
setProfession(2, false)
addon.db.professions.FISHING = nil
frames = {}
assert(loadfile("Core/Options.lua"))("ZoneLens", addon)
assert(addon.db.professions.MINING == false and not frames[4]:GetChecked())
assert(addon.db.professions.FISHING == true and frames[6]:GetChecked())
assert(addon.db.tooltipDuration == 1)

print("ZoneLens tests passed")
