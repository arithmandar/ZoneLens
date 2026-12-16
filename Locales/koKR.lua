local _, addon = ...
if not GetLocale or GetLocale() ~= "koKR" then return end

addon.L.HERBALISM = "약초채집"
addon.L.MINING = "채광"
addon.L.SKINNING = "무두질"
addon.L.FISHING = "낚시"
addon.L.HARDER_WATERS = " (일부 수역: %s)"
