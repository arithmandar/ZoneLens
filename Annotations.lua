---@meta
-- LuaLS declarations for Zone Lens. This file is never loaded by the game.

---@class ZoneLensLocale
---@field FISHING string Fallback name of the Fishing skill.
---@field HARDER_WATERS string Suffix for harder waters; `%s` is the skill value.

---@class ZoneLensAddon
---@field L ZoneLensLocale
---@field zoneLevels table<integer, integer[]> uiMapID -> { minimum level, maximum level }
---@field zoneFishing table<integer, integer[]> uiMapID -> { can fish from, always a catch from, harder waters? }

---Localized name of the Fishing profession, if the client defines it.
---@type string?
PROFESSIONS_FISHING = nil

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
