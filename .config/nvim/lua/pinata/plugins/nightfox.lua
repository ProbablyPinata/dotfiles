return {
    "EdenEast/nightfox.nvim",

    config = function()
        local bg0 = "#040404"
        local orange = "#fc5507"

        local palettes = {
            carbonfox = {
                bg0 = bg0,
                bg1 = "#000000", -- Pure background
                bg2 = bg0,
                bg3 = bg0,
                -- bg4 = bg0,
                sel0 = bg0,
                sel1 = bg0,
            },
            dawnfox = require("pinata.palettes.dawnfox"),
        }
        require('nightfox').setup({
            options = {
                module_defaults = true,

                styles = {               -- Style to be applied to different syntax groups
                    comments = "italic",     -- Value is any valid attr-list value `:help attr-list`
                    conditionals = "NONE",
                    constants = "bold",
                    functions = "NONE",
                    keywords = "NONE",
                    numbers = "NONE",
                    operators = "NONE",
                    preprocs = "bold",
                    strings = "NONE",
                    types = "italic",
                    variables = "NONE",
                },
            },
            palettes = palettes,
            groups = {
                carbonfox = {
                    Pmenu = { bg = bg0, fg = "#f2f4f8" },
                    PmenuSel = { bg = bg0 },
                    FzfLuaNormal = { bg = bg0 },
                    PmenuThumb = { bg = orange, fg = orange },
                    BlinkCmpMenuSelection = { bg = bg0, fg = orange, style = "bold" },
                    PmenuKind = { fg = "#f2f4f8" },
                    PmenuExtra = { fg = "#dfdfe0" },
                    SnacksPickerListCursorLine = { bg = bg0, fg = orange, style = "bold" },
                    SnacksPickerSelected = { fg = orange, style = "bold" },
                    CursorLineNr = { fg = orange },
                    -- WinSeparator = { fg = "#282828" },
                    -- FloatBorder = { fg = "#525252" },
                },
                dawnfox = {
                    FloatBorder = { fg = "#8a8f99" },
                    FzfLuaNormal = { bg = "#e0e0e0" },
                },
            }
        })

        local style = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")

        vim.cmd.colorscheme(vim.trim(style) == "Dark" and "carbonfox" or "dawnfox")

        -- vim.cmd("colorscheme dawnfox")
        vim.opt.cursorline = true
        vim.opt.cursorlineopt = "number"
        vim.opt.colorcolumn = "80"
    end
}
