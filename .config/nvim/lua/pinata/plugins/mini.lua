return {
    "echasnovski/mini.nvim",
    config = function()
        require("mini.align").setup({
            mappings = {
                start = "ga",
                start_with_preview = "gA",
            },
        })
        require("mini.move").setup({
            mappings = {
                left = "<M-h>",
                right = "<M-l>",
                down = "<M-j>",
                up = "<M-k>",
                line_left = "<M-h>",
                line_right = "<M-l>",
                line_down = "<M-j>",
                line_up = "<M-k>",
            },
        })
        require("mini.comment").setup()
        require("mini.pairs").setup()

        local hipatterns
        vim.keymap.set("n", "<leader><leader>c", function()
            if not hipatterns then
                hipatterns = require("mini.hipatterns")
                hipatterns.setup({
                    highlighters = {
                        hex_color = hipatterns.gen_highlighter.hex_color(),
                    },
                })
                return
            end
            hipatterns.toggle(0)
        end, { desc = "Toggle color highlighting" })
    end
}
