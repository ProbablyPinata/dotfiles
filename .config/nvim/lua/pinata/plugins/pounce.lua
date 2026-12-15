return {
"rlane/pounce.nvim",
    config = function()
        require("pounce").setup({
            accept_keys = "arstgmneiowfpbljuyxcdvkh",
            accept_best_key = "<CR>",
            multi_window = true,
        })

        vim.keymap.set(
            { "n", "x", "o" },
            "<leader>s",
            function()
                require("pounce").pounce({})
            end,
            { desc = "Pounce" }
        )

        vim.keymap.set(
            "n",
            "<leader>S",
            function()
                require("pounce").pounce({
                    do_repeat = true,
                })
            end,
            { desc = "Repeat Pounce" }
        )

        vim.keymap.set(
            { "x", "o" },
            "<leader>r",
            function()
                require("pounce").pounce({})
            end,
            { desc = "Pounce" }
        )
    end,
}
