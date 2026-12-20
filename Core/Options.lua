local _, addon = ...

local DEFAULT_TOOLTIP_DURATION = 2
local MIN_TOOLTIP_DURATION = 1
local MAX_TOOLTIP_DURATION = 5

ZoneLensDB = ZoneLensDB or {}
addon.db = ZoneLensDB

local duration = tonumber(addon.db.tooltipDuration)
if not duration or duration < MIN_TOOLTIP_DURATION or duration > MAX_TOOLTIP_DURATION
        or duration ~= math.floor(duration) then
    duration = DEFAULT_TOOLTIP_DURATION
end
addon.db.tooltipDuration = duration

addon.db.professions = addon.db.professions or {}
local professionKeys = { "HERBALISM", "MINING", "SKINNING", "FISHING" }
for _, key in ipairs(professionKeys) do
    if addon.db.professions[key] == nil then
        addon.db.professions[key] = true
    end
end

local panel = CreateFrame("Frame")
panel.name = "Zone Lens"

local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -16)
title:SetText(panel.name)

local label = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
label:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -16)
label:SetText(addon.L.TOOLTIP_DURATION)

local valueText = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
valueText:SetPoint("LEFT", label, "RIGHT", 8, 0)
valueText:SetText(tostring(duration))

local slider = CreateFrame("Slider", "ZoneLensTooltipDurationSlider", panel, "OptionsSliderTemplate")
slider:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -24)
slider:SetMinMaxValues(MIN_TOOLTIP_DURATION, MAX_TOOLTIP_DURATION)
slider:SetValueStep(1)
slider:SetObeyStepOnDrag(true)
slider:SetScript("OnValueChanged", function(_, value)
    duration = math.floor(value + 0.5)
    addon.db.tooltipDuration = duration
    valueText:SetText(tostring(duration))
end)
slider:SetValue(duration)

local professionsLabel = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
professionsLabel:SetPoint("TOPLEFT", slider, "BOTTOMLEFT", 0, -32)
professionsLabel:SetText(addon.L.SHOW_GATHERING_SKILLS)

local function AddProfessionCheckbox(key, index)
    local checkbox = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
    checkbox:SetSize(24, 24)
    checkbox:SetPoint("TOPLEFT", professionsLabel, "BOTTOMLEFT", 0, -8 - (index - 1) * 28)
    checkbox:SetChecked(addon.db.professions[key])
    checkbox:SetScript("OnClick", function(self)
        addon.db.professions[key] = not not self:GetChecked()
    end)

    local checkboxLabel = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    checkboxLabel:SetPoint("LEFT", checkbox, "RIGHT", 4, 0)
    checkboxLabel:SetText(addon.L[key])
end

for index, key in ipairs(professionKeys) do
    AddProfessionCheckbox(key, index)
end

if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
    local category = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
    Settings.RegisterAddOnCategory(category)
elseif InterfaceOptions_AddCategory then
    InterfaceOptions_AddCategory(panel)
else
    error("Zone Lens: no supported options panel registration API is available")
end
