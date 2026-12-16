local _, addon = ...
if not GetLocale or GetLocale() ~= "frFR" then return end

addon.L.HERBALISM = "Herboristerie"
addon.L.MINING = "Minage"
addon.L.SKINNING = "Dépeçage"
addon.L.FISHING = "Pêche"
addon.L.HARDER_WATERS = " (certaines eaux : %s)"
