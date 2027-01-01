return {
    "stevearc/conform.nvim",
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                c = { "clang_format" },
                cpp = { "clang_format" },
                tex = { "latexindent" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
            },
            format_on_save = function(bufnr)
                local filetype = vim.bo[bufnr].filetype
                if filetype == "tex" then
                    return { timeout_ms = 10000, lsp_format = "never" }
                end
                if
                    filetype == "c"
                    or filetype == "cpp"
                    or filetype == "typescript"
                    or filetype == "typescriptreact"
                then
                    return { lsp_format = "never" }
                end
            end,
        })
    end,
}
