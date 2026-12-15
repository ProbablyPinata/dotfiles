return {
    "mfussenegger/nvim-dap",
    config = function()
        require("dap-view").setup({
            auto_toggle = true,
            windows = {
                size = 0.3,
                position = "right",
                terminal = {
                    size = 0.3,
                    position = "below",
                },
            },
            winbar = {
                default_section = "scopes",
            },
        })
        require("dap-python").setup("python3")
        require("nvim-dap-virtual-text").setup({
            virt_text_pos = "eol",
        })

        vim.api.nvim_create_autocmd("FileType", {
            pattern = "python",
            callback = function(event)
                local opts = { buffer = event.buf, desc = "Debug Python test" }
                vim.keymap.set("n", "<leader>dt", require("dap-python").test_method, opts)
                vim.keymap.set("n", "<leader>dT", require("dap-python").test_class, opts)
                vim.keymap.set("x", "<leader>dx", require("dap-python").debug_selection, opts)
            end,
        })
    end,
    keys = {
        { "<leader>ds", function() require("dap").continue() end, desc = "Debug: Start or continue" },
        { "<leader>dn", function() require("dap").step_over() end, desc = "Debug: Step over" },
        { "<leader>di", function() require("dap").step_into() end, desc = "Debug: Step into" },
        { "<leader>do", function() require("dap").step_out() end, desc = "Debug: Step out" },
        { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: Toggle breakpoint" },
        { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, desc = "Debug: Conditional breakpoint" },
        { "<leader>dv", function() require("dap-view").toggle(true) end, desc = "Debug: Toggle UI" },
        { "<leader>de", function() require("dap-view").hover() end, desc = "Debug: Evaluate expression" },
        { "<leader>dr", function() require("dap").repl.open() end, desc = "Debug: Open REPL" },
        { "<leader>dS", function() require("dap").restart() end, desc = "Debug: Restart session" },
    },
}
