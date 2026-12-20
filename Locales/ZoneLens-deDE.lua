local _, addon = ...
if not GetLocale or GetLocale() ~= "deDE" then return end

addon.L.HERBALISM = "Kräuterkunde"
addon.L.MINING = "Bergbau"
addon.L.SKINNING = "Kürschnerei"
addon.L.FISHING = "Angeln"
addon.L.HARDER_WATERS = " (manche Gewässer: %s)"
addon.L.TOOLTIP_DURATION = "Anzeigedauer des Tooltips (Sekunden)"
addon.L.SHOW_GATHERING_SKILLS = "Sammelberufe anzeigen"
