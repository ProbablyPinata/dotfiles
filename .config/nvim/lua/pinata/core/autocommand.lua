vim.filetype.add({
    extension = {
        p4 = "p4",
        P4 = "p4",
    },
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        local supports_math = vim.bo.filetype == "tex" or vim.bo.filetype == "markdown"
        vim.opt_local.conceallevel = supports_math and 2 or vim.go.conceallevel
    end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  callback = function()
    vim.cmd("wincmd L")
  end,
})
