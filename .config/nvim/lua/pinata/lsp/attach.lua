local M = {}

function M.setup()
    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(args)
            local client = vim.lsp.get_client_by_id(args.data.client_id)
            if client and client:supports_method("textDocument/inlayHint", args.buf) then
                vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
            end

            local opts = { buffer = args.buf }
            vim.keymap.set("n", "gd", vim.lsp.buf.definition,
                vim.tbl_extend("force", opts, { desc = "LSP: Definition" }))
            vim.keymap.set("n", "gD", vim.lsp.buf.declaration,
                vim.tbl_extend("force", opts, { desc = "LSP: Declaration" }))
            vim.keymap.set("n", "<leader>ws", vim.lsp.buf.workspace_symbol,
                vim.tbl_extend("force", opts, { desc = "LSP: Workspace symbols" }))
        end,
    })
end

return M
