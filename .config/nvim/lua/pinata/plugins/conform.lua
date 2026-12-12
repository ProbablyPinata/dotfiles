return {
    "stevearc/conform.nvim",
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                c = { "clang_format" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
            },
            format_on_save = function(bufnr)
                local filetype = vim.bo[bufnr].filetype
                if filetype == "c" or filetype == "typescript" or filetype == "typescriptreact" then
                    return { lsp_format = "never" }
                end
            end,
        })
    end,
}
