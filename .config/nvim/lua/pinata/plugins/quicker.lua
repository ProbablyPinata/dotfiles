return {
    "stevearc/quicker.nvim",
    opts = {},
    keys = {
        {
            "<leader>qt",
            function()
                require("quicker").toggle()
            end,
            desc = "Toggle quickfix",
        },
        {
            "<leader>ql",
            function()
                require("quicker").toggle({ loclist = true })
            end,
            desc = "Toggle location list",
        },
    },
}
