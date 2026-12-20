local _, addon = ...
if not GetLocale or GetLocale() ~= "ruRU" then return end

addon.L.HERBALISM = "Травничество"
addon.L.MINING = "Горное дело"
addon.L.SKINNING = "Снятие шкур"
addon.L.FISHING = "Рыбная ловля"
addon.L.HARDER_WATERS = " (некоторые водоёмы: %s)"
addon.L.TOOLTIP_DURATION = "Время отображения подсказки (секунды)"
addon.L.SHOW_GATHERING_SKILLS = "Показывать навыки собирательства"
