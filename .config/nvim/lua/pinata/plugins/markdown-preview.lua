return {
  "iamcco/markdown-preview.nvim",
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
    vim.g.mkdp_markdown_css = "expand(~/.config/markdown/github-markdown-dark.css)"
  end,
}
