local _, addon = ...
if not GetLocale or GetLocale() ~= "zhCN" then return end

addon.L.HERBALISM = "草药学"
addon.L.MINING = "采矿"
addon.L.SKINNING = "剥皮"
addon.L.FISHING = "钓鱼"
addon.L.HARDER_WATERS = "（部分水域：%s）"
