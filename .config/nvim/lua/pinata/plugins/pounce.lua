keturn {
"rlane/pounce.nvim",
    config = function()
        require("pounce").setup({
            accept_keys = "ARSTGMNEIOWFPBLJUYXCDVKH",
            accept_best_key = "<CR>",
            multi_window = true,
        })

        vim.keymap.set(
            { "n", "x", "o" },
            "s",
            function()
                require("pounce").pounce({})
            end,
            { desc = "Pounce" }
        )

        vim.keymap.set(
            "n",
            "S",
            function()
                require("pounce").pounce({
                    do_repeat = true,
                })
            end,
            { desc = "Repeat Pounce" }
        )
    end,
}
