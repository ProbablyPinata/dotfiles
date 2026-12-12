return {
    "neovim/nvim-lspconfig",
    config = function()
        local servers = { "lua_ls", "bashls", "clangd", "texlab", "ts_ls", "marksman" }

        require("mason").setup()

        require("mason-lspconfig").setup({
            ensure_installed = servers,
            automatic_enable = false,
        })

        vim.lsp.config("*", {
            capabilities = require("blink.cmp").get_lsp_capabilities(),
        })

        require("pinata.lsp.attach").setup()
        vim.lsp.enable(servers)
    end,
}
