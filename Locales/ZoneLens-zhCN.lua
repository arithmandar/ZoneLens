local _, addon = ...
if not GetLocale or GetLocale() ~= "zhCN" then return end

addon.L.HERBALISM = "草药学"
addon.L.MINING = "采矿"
addon.L.SKINNING = "剥皮"
addon.L.FISHING = "钓鱼"
addon.L.HARDER_WATERS = "（部分水域：%s）"
addon.L.TOOLTIP_DURATION = "提示框显示时长（秒）"
addon.L.SHOW_GATHERING_SKILLS = "显示采集技能"
