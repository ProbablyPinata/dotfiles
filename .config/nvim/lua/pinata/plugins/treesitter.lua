return {
    {
        "nvim-treesitter/nvim-treesitter",
        config = function()
            local treesitter = require("nvim-treesitter")
            local parsers = {
                "c",
                "lua",
                "vim",
                "vimdoc",
                "query",
                "html",
                "haskell",
                "bash",
                "kotlin",
                "cpp",
                "toml",
                "markdown",
                "markdown_inline",
                "latex",
                "scala",
                "python",
            }

            treesitter.setup({
                install_dir = vim.fn.stdpath("data") .. "/site",
            })

            vim.api.nvim_create_user_command("TSInstallConfiguredParsers", function()
                treesitter.install(parsers)
            end, { desc = "Install configured Tree-sitter parsers" })

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
                pattern = {
                    "c",
                    "lua",
                    "vim",
                    "vimdoc",
                    "query",
                    "html",
                    "haskell",
                    "sh",
                    "kotlin",
                    "cpp",
                    "toml",
                    "markdown",
                    "tex",
                    "scala",
                    "python",
                },
                callback = function()
                    vim.treesitter.start()
                end,
            })
        end
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        config = function()
            require('treesitter-context').setup{
                enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
                max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
                min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
                line_numbers = true,
                multiline_threshold = 20, -- Maximum number of lines to show for a single context
                trim_scope = 'outer', -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
                mode = 'cursor',  -- Line used to calculate context. Choices: 'cursor', 'topline'
                -- Separator between context and content. Should be a single character string, like '-'.
                -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
                separator = nil,
                zindex = 20, -- The Z-index of the context window
                on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
            }
        end
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                    include_surrounding_whitespace = false,
                },
                move = { set_jumps = true },
            })

            local move = require("nvim-treesitter-textobjects.move")

            vim.keymap.set({ "n", "x", "o" }, "]f", function()
                move.goto_next_start("@function.outer", "textobjects")
            end, { desc = "Next function" })
            vim.keymap.set({ "n", "x", "o" }, "[f", function()
                move.goto_previous_start("@function.outer", "textobjects")
            end, { desc = "Previous function" })
            vim.keymap.set({ "n", "x", "o" }, "]c", function()
                move.goto_next_start("@class.outer", "textobjects")
            end, { desc = "Next class" })
            vim.keymap.set({ "n", "x", "o" }, "[c", function()
                move.goto_previous_start("@class.outer", "textobjects")
            end, { desc = "Previous class" })
            vim.keymap.set({ "n", "x", "o" }, "]a", function()
                move.goto_next_start("@parameter.inner", "textobjects")
            end, { desc = "Next parameter" })
            vim.keymap.set({ "n", "x", "o" }, "[a", function()
                move.goto_previous_start("@parameter.inner", "textobjects")
            end, { desc = "Previous parameter" })
            vim.keymap.set({ "n", "x", "o" }, "]l", function()
                move.goto_next_start("@loop.outer", "textobjects")
            end, { desc = "Next loop" })
            vim.keymap.set({ "n", "x", "o" }, "[l", function()
                move.goto_previous_start("@loop.outer", "textobjects")
            end, { desc = "Previous loop" })
            vim.keymap.set({ "n", "x", "o" }, "]m", function()
                move.goto_next_start("@call.outer", "textobjects")
            end, { desc = "Next call" })
            vim.keymap.set({ "n", "x", "o" }, "[m", function()
                move.goto_previous_start("@call.outer", "textobjects")
            end, { desc = "Previous call" })
        end,
    },
}
