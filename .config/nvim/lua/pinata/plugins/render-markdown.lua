return {
  'MeanderingProgrammer/render-markdown.nvim',
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    heading = {
      enabled = true,
      icons = { '▶ ', '● ', '■ ', '◆ ', '○ ', '□ ', '◇ ' },
    },
    link = {
      wiki = {
        icon = '󰌷 ',
      },
    },
    bullet = {
      enabled = false
    },
    code = {
      border = 'thick',
    }
  },
}
