return {
    "neovim/nvim-lspconfig",
    config = function()
        require("mason").setup()

        require("mason-lspconfig").setup({
            ensure_installed = { "lua_ls", "bashls", "clangd", "texlab", "ts_ls", "marksman" },
            automatic_enable = false,
        })

        local capabilities = require('blink.cmp').get_lsp_capabilities()
        vim.lsp.config('*', {
            capabilities = capabilities,
        })
        vim.lsp.config('texlab', {
            filetypes = { 'tex', 'plaintex', 'bib', 'ltx' },
        })
        vim.lsp.enable({
            'clangd',
            'lua_ls',
            'bashls',
            'texlab',
            'ts_ls',
            'marksman',
        })
    end
}
