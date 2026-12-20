---@meta
-- LuaLS declarations for Zone Lens. This file is never loaded by the game.

---@class ZoneLensLocale
---@field HERBALISM string
---@field MINING string
---@field SKINNING string
---@field FISHING string
---@field HARDER_WATERS string Suffix for harder waters; `%s` is the skill value.
---@field TOOLTIP_DURATION string
---@field SHOW_GATHERING_SKILLS string

---@class ZoneLensAddon
---@field L ZoneLensLocale
---@field db ZoneLensSavedVariables
---@field zoneLevels table<integer, integer[]> uiMapID -> { minimum level, maximum level }
---@field zoneHerbalism table<integer, integer[]> uiMapID -> { lowest herb, highest herb }
---@field zoneMining table<integer, integer[]> uiMapID -> { lowest vein, highest vein }
---@field zoneFishing table<integer, integer[]> uiMapID -> { can fish from, always a catch from, harder waters? }

---@class ZoneLensSavedVariables
---@field tooltipDuration number
---@field professions table<string, boolean>

---@return integer? prof1
---@return integer? prof2
---@return integer? archaeology
---@return integer? fishing
---@return integer? cooking
function GetProfessions() end

---@param index integer
---@return string name
---@return integer icon
---@return integer skillLevel
---@return integer maxSkillLevel
---@return integer numAbilities
---@return integer spellOffset
---@return integer skillLine
---@return integer skillModifier
---@return integer specializationIndex
---@return integer specializationOffset
function GetProfessionInfo(index) end

---@return integer numSkillLines
function GetNumSkillLines() end

---@param index integer
---@return string skillName
---@return boolean isHeader
---@return boolean isExpanded
---@return integer skillRank
---@return integer numTempPoints
---@return integer skillModifier
---@return integer skillMaxRank
---@return boolean isAbandonable
---@return integer stepCost
---@return integer rankCost
---@return integer minLevel
---@return integer skillCostType
---@return string skillDescription
function GetSkillLineInfo(index) end
