return {
    "hiphish/rainbow-delimiters.nvim",
    config = function()
        require("rainbow-delimiters.setup").setup({
            highlight = {
                "RainbowDelimiterYellow",
                "RainbowDelimiterViolet",
                "RainbowDelimiterRed",
                "RainbowDelimiterOrange",
                "RainbowDelimiterBlue",
            },
        })
    end
}
