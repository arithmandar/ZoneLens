local _, addon = ...

local strings = {
    enUS = { FISHING = "Fishing", HARDER_WATERS = " (some waters: %s)" },
    deDE = { FISHING = "Angeln", HARDER_WATERS = " (manche Gewässer: %s)" },
    esES = { FISHING = "Pesca", HARDER_WATERS = " (algunas aguas: %s)" },
    esMX = { FISHING = "Pesca", HARDER_WATERS = " (algunas aguas: %s)" },
    frFR = { FISHING = "Pêche", HARDER_WATERS = " (certaines eaux : %s)" },
    itIT = { FISHING = "Pesca", HARDER_WATERS = " (alcune acque: %s)" },
    koKR = { FISHING = "낚시", HARDER_WATERS = " (일부 수역: %s)" },
    ptBR = { FISHING = "Pesca", HARDER_WATERS = " (algumas águas: %s)" },
    ruRU = { FISHING = "Рыбная ловля", HARDER_WATERS = " (некоторые водоёмы: %s)" },
    zhCN = { FISHING = "钓鱼", HARDER_WATERS = "（部分水域：%s）" },
    zhTW = { FISHING = "釣魚", HARDER_WATERS = "（部分水域：%s）" },
}

local locale = GetLocale and GetLocale()
addon.L = setmetatable(strings[locale] or {}, { __index = strings.enUS })
