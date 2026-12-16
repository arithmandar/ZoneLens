local _, addon = ...

addon.L = setmetatable({}, { __index = {
    HERBALISM = "Herbalism",
    MINING = "Mining",
    SKINNING = "Skinning",
    FISHING = "Fishing",
    HARDER_WATERS = " (some waters: %s)",
} })
