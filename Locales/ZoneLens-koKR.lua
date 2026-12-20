local _, addon = ...
if not GetLocale or GetLocale() ~= "koKR" then return end

addon.L.HERBALISM = "약초채집"
addon.L.MINING = "채광"
addon.L.SKINNING = "무두질"
addon.L.FISHING = "낚시"
addon.L.HARDER_WATERS = " (일부 수역: %s)"
addon.L.TOOLTIP_DURATION = "툴팁 표시 시간(초)"
addon.L.SHOW_GATHERING_SKILLS = "채집 숙련도 표시"
