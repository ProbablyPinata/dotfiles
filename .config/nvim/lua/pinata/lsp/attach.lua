local M = {}

function M.setup()
    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(args)
            local client = vim.lsp.get_client_by_id(args.data.client_id)
            if client then
                vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
                    buffer = args.buf,
                    desc = "Goto Definition",
                })
                vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {
                    buffer = args.buf,
                    desc = "Goto Declaration",
                })
                vim.keymap.set("n", "<leader>ws", vim.lsp.buf.workspace_symbol, {
                    buffer = args.buf,
                    desc = "Workspace Symbols",
                })
                vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
                    buffer = args.buf,
                    desc = "Code Action",
                })
            end
            if client and client:supports_method("textDocument/inlayHint", args.buf) then
                vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
            end
        end,
    })
end

return M
