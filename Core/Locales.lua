local _, addon = ...

local strings = {
    enUS = {
        HERBALISM = "Herbalism",
        MINING = "Mining",
        SKINNING = "Skinning",
        FISHING = "Fishing",
        HARDER_WATERS = " (some waters: %s)",
    },
    deDE = {
        HERBALISM = "Kräuterkunde",
        MINING = "Bergbau",
        SKINNING = "Kürschnerei",
        FISHING = "Angeln",
        HARDER_WATERS = " (manche Gewässer: %s)",
    },
    esES = {
        HERBALISM = "Herboristería",
        MINING = "Minería",
        SKINNING = "Desuello",
        FISHING = "Pesca",
        HARDER_WATERS = " (algunas aguas: %s)",
    },
    esMX = {
        HERBALISM = "Herboristería",
        MINING = "Minería",
        SKINNING = "Desuello",
        FISHING = "Pesca",
        HARDER_WATERS = " (algunas aguas: %s)",
    },
    frFR = {
        HERBALISM = "Herboristerie",
        MINING = "Minage",
        SKINNING = "Dépeçage",
        FISHING = "Pêche",
        HARDER_WATERS = " (certaines eaux : %s)",
    },
    itIT = {
        HERBALISM = "Erbalismo",
        MINING = "Estrazione",
        SKINNING = "Scuoiatura",
        FISHING = "Pesca",
        HARDER_WATERS = " (alcune acque: %s)",
    },
    koKR = {
        HERBALISM = "약초채집",
        MINING = "채광",
        SKINNING = "무두질",
        FISHING = "낚시",
        HARDER_WATERS = " (일부 수역: %s)",
    },
    ptBR = {
        HERBALISM = "Herborismo",
        MINING = "Mineração",
        SKINNING = "Esfolamento",
        FISHING = "Pesca",
        HARDER_WATERS = " (algumas águas: %s)",
    },
    ruRU = {
        HERBALISM = "Травничество",
        MINING = "Горное дело",
        SKINNING = "Снятие шкур",
        FISHING = "Рыбная ловля",
        HARDER_WATERS = " (некоторые водоёмы: %s)",
    },
    zhCN = {
        HERBALISM = "草药学",
        MINING = "采矿",
        SKINNING = "剥皮",
        FISHING = "钓鱼",
        HARDER_WATERS = "（部分水域：%s）",
    },
    zhTW = {
        HERBALISM = "草藥學",
        MINING = "採礦",
        SKINNING = "剝皮",
        FISHING = "釣魚",
        HARDER_WATERS = "（部分水域：%s）",
    },
}

local locale = GetLocale and GetLocale()
addon.L = setmetatable(strings[locale] or {}, { __index = strings.enUS })
