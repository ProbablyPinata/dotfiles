vim.filetype.add({
    extension = {
        p4 = "p4",
        P4 = "p4",
    },
})

vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
        vim.cmd("mksession! Session.vim")
    end,
})
