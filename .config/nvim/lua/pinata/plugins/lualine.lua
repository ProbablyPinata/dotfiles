return {
  'nvim-lualine/lualine.nvim',
  config = function()
    local lualine = require('lualine')

    -- stylua: ignore
    local colors = {
      bg       = '#000000',
      fg       = '#f2f4f8',
      grey     = '#dfdfe0',
      surface  = '#282828',
      yellow   = '#08bdba',
      cyan     = '#3ddbd9',
      darkblue = '#78a9ff',
      green    = '#25be6a',
      purple   = '#be95ff',
      violet   = '#c8a5ff',
      blue     = '#78a9ff',
      red      = '#ee5396',
    }

    local conditions = {
      buffer_not_empty = function()
        return vim.fn.expand('%:t') ~= ''
      end,
      hide_in_width = function()
        return vim.fn.winwidth(0) > 80
      end,
    }

    lualine.setup({
      options = {
        component_separators = '',
        section_separators = '',
        theme = {
          normal = { c = { fg = colors.fg, bg = colors.surface } },
          inactive = { c = { fg = colors.fg, bg = colors.surface } },
        },
      },
      sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {
          {
            'filename',
            cond = conditions.buffer_not_empty,
            color = { fg = colors.bg, bg = colors.cyan, gui = 'bold' },
          },
          {
            'filesize',
            cond = conditions.buffer_not_empty,
          },
          { 'location' },
          { 'progress', color = { fg = colors.fg, gui = 'bold' } },
          function()
            return '%='
          end,
        },
        lualine_x = {
          {
            'diagnostics',
            sources = { 'nvim_diagnostic' },
            symbols = { error = 'E', warn = 'W', info = 'I' },
            diagnostics_color = {
              error = { bg = colors.red, fg = colors.bg },
              warn = { bg = colors.purple, fg = colors.bg },
              info = { fg = colors.blue },
            },
          },
          {
            function()
              local msg = 'No Active Lsp'
              local buf_ft = vim.api.nvim_get_option_value('filetype', { buf = 0 })
              local clients = vim.lsp.get_clients()
              if next(clients) == nil then
                return msg
              end
              for _, client in ipairs(clients) do
                local filetypes = client.config.filetypes
                if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
                  return client.name
                end
              end
              return msg
            end,
            icons_enabled = false,
            color = { fg = colors.grey, gui = 'bold' },
          },
          {
            'o:encoding',
            fmt = string.upper,
            cond = conditions.hide_in_width,
            color = { fg = colors.grey, gui = 'bold' },
          },
          {
            'fileformat',
            fmt = string.upper,
            icons_enabled = false,
            color = { fg = colors.grey, gui = 'bold' },
          },
          {
            'branch',
            icons_enabled = false,
            color = { fg = colors.bg, bg = colors.yellow, gui = 'bold' },
          },
        },
        lualine_y = {},
        lualine_z = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
      },
    })
  end,
}
