return {
    "echasnovski/mini.nvim",
    config = function()
        local indentscope = require("mini.indentscope")
        indentscope.setup({
            draw = {
                delay = 0,
                animation = indentscope.gen_animation.cubic({ easing = "in-out", duration = 10, unit = "step" }),
            },
            symbol = "│",
        })
        local function set_indentscope_highlight()
            vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { link = "Special" })
        end
        set_indentscope_highlight()
        vim.api.nvim_create_autocmd("ColorScheme", { callback = set_indentscope_highlight })

        local notify = require("mini.notify")
        notify.setup({
            content = {
                format = function(notification)
                    return notification.msg
                end,
            },
            window = {
                max_width_share = 0.4,
                winblend = 0,
                config = { border = "single" },
            },
        })
        vim.notify = notify.make_notify({
            ERROR = { duration = 3000 },
            WARN = { duration = 3000 },
            INFO = { duration = 3000 },
            DEBUG = { duration = 3000 },
            TRACE = { duration = 3000 },
        })
        vim.keymap.set("n", "<leader>nh", function()
            notify.show_history()
        end, { desc = "Notification History" })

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
        require("mini.pairs").setup()

        require("mini.surround").setup({
            mappings = {
                add = "<leader>sa",
                delete = "<leader>sd",
                find = "<leader>sf",
                find_left = "<leader>sF",
                highlight = "<leader>sh",
                replace = "<leader>sr",
                suffix_last = "l",
                suffix_next = "n",
            },
        })

        require("mini.splitjoin").setup()

        local hipatterns = require("mini.hipatterns")
        hipatterns.setup({
            highlighters = {
                hex_color = hipatterns.gen_highlighter.hex_color(),
                fix = { pattern = "%f[%w]()FIX()%f[%W]", group = "DiagnosticError" },
                fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "DiagnosticError" },
                hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "DiagnosticWarn" },
                todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "Todo" },
                warn = { pattern = "%f[%w]()WARN()%f[%W]", group = "DiagnosticWarn" },
                perf = { pattern = "%f[%w]()PERF()%f[%W]", group = "DiagnosticHint" },
                note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "DiagnosticInfo" },
                test = { pattern = "%f[%w]()TEST()%f[%W]", group = "DiagnosticInfo" },
            },
        })

        vim.keymap.set("n", "<leader><leader>c", function()
            hipatterns.toggle(0)
        end, { desc = "Toggle pattern highlighting" })
    end
}
