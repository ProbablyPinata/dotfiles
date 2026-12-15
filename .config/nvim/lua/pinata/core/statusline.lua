local c = {
  bg = '#000000', fg = '#f2f4f8', grey = '#dfdfe0', surface = '#282828',
  yellow = '#08bdba', cyan = '#3ddbd9', purple = '#be95ff',
  blue = '#78a9ff', red = '#ee5396',
}

local function set_hl()
  local hl = vim.api.nvim_set_hl
  hl(0, 'StatusLine',   { fg = c.fg, bg = c.surface })
  hl(0, 'StatusLineNC', { fg = c.fg, bg = c.surface })
  hl(0, 'StlFile',   { fg = c.bg,   bg = c.cyan,   bold = true })
  hl(0, 'StlProg',   { fg = c.fg,   bg = c.surface, bold = true })
  hl(0, 'StlGrey',   { fg = c.grey, bg = c.surface, bold = true })
  hl(0, 'StlBranch', { fg = c.bg,   bg = c.yellow, bold = true })
  hl(0, 'StlErr',    { fg = c.bg,   bg = c.red })
  hl(0, 'StlWarn',   { fg = c.bg,   bg = c.purple })
  hl(0, 'StlInfo',   { fg = c.blue, bg = c.surface })
end
set_hl()
vim.api.nvim_create_autocmd('ColorScheme', { callback = set_hl })

-- async git branch, cached per buffer
local function update_branch(buf)
  local dir = vim.fn.expand('#' .. buf .. ':p:h')
  if vim.fn.isdirectory(dir) == 0 then return end
  vim.system({ 'git', 'branch', '--show-current' }, { cwd = dir, text = true }, function(r)
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(buf) then
        vim.b[buf].stl_branch = r.code == 0 and vim.trim(r.stdout) or ''
        vim.cmd.redrawstatus()
      end
    end)
  end)
end
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'FocusGained' }, {
  callback = function(a) update_branch(a.buf) end,
})

local function seg(hl, text) return '%#' .. hl .. '# ' .. text .. ' %*' end

local function filesize()
  local s = vim.fn.getfsize(vim.fn.expand('%:p'))
  if s < 0 then return '' end
  if s < 1024 then return s .. 'B' end
  local units, i = { 'KB', 'MB', 'GB' }, 0
  repeat s = s / 1024; i = i + 1 until s < 1024 or i == 3
  return string.format('%.1f%s', s, units[i])
end

local function progress()
  local l, total = vim.fn.line('.'), vim.fn.line('$')
  if l == 1 then return 'Top' elseif l == total then return 'Bot' end
  return string.format('%d%%%%', math.floor(l / total * 100))
end

local function lsp_name()
  local ft = vim.bo.filetype
  for _, cl in ipairs(vim.lsp.get_clients()) do
    local fts = cl.config.filetypes
    if fts and vim.tbl_contains(fts, ft) then return cl.name end
  end
  return 'No Active Lsp'
end

local function diagnostics()
  local n = vim.diagnostic.count(0)
  local S = vim.diagnostic.severity
  local out = ''
  if (n[S.ERROR] or 0) > 0 then out = out .. seg('StlErr', 'E:' .. n[S.ERROR]) end
  if (n[S.WARN] or 0) > 0 then out = out .. seg('StlWarn', 'W:' .. n[S.WARN]) end
  if (n[S.INFO] or 0) > 0 then out = out .. seg('StlInfo', 'I:' .. n[S.INFO]) end
  return out
end

local function build()
  -- inactive windows: blank bar
  if vim.g.statusline_winid ~= vim.api.nvim_get_current_win() then return '' end

  local parts = {}
  local add = function(s) parts[#parts + 1] = s end

  local name = vim.fn.expand('%:t')
  if name ~= '' then
    name = name:gsub('%%', '%%%%')
    add(seg('StlFile', name .. '%m%r'))
    add(' ' .. filesize())
  end
  add(' %3l:%-2v')
  add(seg('StlProg', progress()))
  add('%=')
  add(diagnostics())
  add(seg('StlGrey', lsp_name()))
  if vim.fn.winwidth(0) > 80 then
    add(seg('StlGrey', (vim.o.encoding or ''):upper()))
  end
  add(seg('StlGrey', vim.bo.fileformat:upper()))
  local br = vim.b.stl_branch
  if br and br ~= '' then add(seg('StlBranch', br:gsub('%%', '%%%%'))) end
  return table.concat(parts)
end

function _G.Statusline()
  local ok, res = pcall(build)
  if ok then return res end
  return 'STL ERR: ' .. tostring(res):gsub('%%', '%%%%')
end

vim.o.laststatus = 2
vim.o.showmode = false -- lualine setup had no mode component
vim.opt.fillchars:append({ stl = ' ', stlnc = ' ' })

local function apply() vim.o.statusline = '%!v:lua.Statusline()' end
apply()
-- re-apply after startup in case another plugin (e.g. lualine) overwrote it
vim.api.nvim_create_autocmd({ 'VimEnter', 'ColorScheme' }, { callback = apply })
