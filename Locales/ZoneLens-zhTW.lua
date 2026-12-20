local _, addon = ...
if not GetLocale or GetLocale() ~= "zhTW" then return end

addon.L.HERBALISM = "草藥學"
addon.L.MINING = "採礦"
addon.L.SKINNING = "剝皮"
addon.L.FISHING = "釣魚"
addon.L.HARDER_WATERS = "（部分水域：%s）"
addon.L.TOOLTIP_DURATION = "提示框顯示時間（秒）"
addon.L.SHOW_GATHERING_SKILLS = "顯示採集技能"
