return {
    "echasnovski/mini.nvim",
    config = function()
        local ai = require("mini.ai")
        ai.setup({
            custom_textobjects = {
                f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
                c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
                a = ai.gen_spec.treesitter({ a = "@parameter.outer", i = "@parameter.inner" }),
                l = ai.gen_spec.treesitter({ a = "@loop.outer", i = "@loop.inner" }),
                d = ai.gen_spec.treesitter({ a = "@conditional.outer", i = "@conditional.inner" }),
                m = ai.gen_spec.treesitter({ a = "@call.outer", i = "@call.inner" }),
                ["="] = ai.gen_spec.treesitter({ a = "@assignment.outer", i = "@assignment.inner" }),
            },
            mappings = {
                around = "a",
                inside = "i",
                around_next = "an",
                inside_next = "in",
                around_last = "aL",
                inside_last = "iL",
                goto_left = "g[",
                goto_right = "g]",
            },
        })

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
        require("mini.pairs").setup()
        require("mini.surround").setup()
        require("mini.splitjoin").setup()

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
