local _, addon = ...
if not GetLocale or GetLocale() ~= "esES" then return end

addon.L.HERBALISM = "Herboristería"
addon.L.MINING = "Minería"
addon.L.SKINNING = "Desuello"
addon.L.FISHING = "Pesca"
addon.L.HARDER_WATERS = " (algunas aguas: %s)"
addon.L.TOOLTIP_DURATION = "Duración del tooltip (segundos)"
addon.L.SHOW_GATHERING_SKILLS = "Mostrar habilidades de recolección"
