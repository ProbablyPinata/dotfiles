return {
    'hiphish/rainbow-delimiters.nvim',
    config = function()
        require('rainbow-delimiters.setup').setup {
            strategy = {
                -- ...
            },
            query = {
                -- ...
            },
            highlight = {
                "TSRainbowYellow",
                "TSRainbowViolet",
                "TSRainbowRed",
                "TSRainbowOrange",
                "TSRainbowBlue",
            },
        }
    end
}
