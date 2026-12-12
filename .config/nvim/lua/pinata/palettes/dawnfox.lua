local function shade(base, bright)
    return {
        base = base,
        bright = bright,
        dim = base,
    }
end

return {
    black = shade("#282828", "#525252"),
    red = shade("#c2185b", "#a2191f"),
    green = shade("#198038", "#0e6027"),
    yellow = shade("#8a5700", "#684e00"),
    blue = shade("#0f62fe", "#0043ce"),
    magenta = shade("#8a3ffc", "#6929c4"),
    cyan = shade("#007d79", "#005d5d"),
    white = shade("#e0e0e0", "#ffffff"),

    -- Nightfox colours without direct Ghostty equivalents
    orange = shade("#8a5700", "#684e00"),
    pink = shade("#c2185b", "#a2191f"),

    bg0 = "#e0e0e0", -- darker/inactive areas
    bg1 = "#f2f4f8", -- main background
    bg2 = "#d8dbe2", -- statusline/folds/colorcolumn
    bg3 = "#e0e0e0", -- cursor line
    bg4 = "#d8dbe2", -- borders/conceal

    fg0 = "#161616",
    fg1 = "#161616",
    fg2 = "#525252",
    fg3 = "#525252",

    sel0 = "#d8dbe2",
    sel1 = "#d8dbe2",
    comment = "#525252",
}
