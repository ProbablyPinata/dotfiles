local o = vim.opt
local g = vim.g
local wo = vim.wo

-- g.loaded_python3_provider = 0

o.winborder = 'single'

-- Let leader and other key sequences time out
o.timeout = true
o.timeoutlen = 300
o.list = true

-- Line numbering
o.number         = true
o.relativenumber = true

o.showmode = false

-- Extra column to stop code
-- shifting all the time
wo.signcolumn = "yes"

-- Indent Choice and Newlines
o.tabstop     = 8 -- make tabs appear 8 characters wide
o.softtabstop = 0 -- non-zero will mix spaces and tabs
o.shiftwidth  = 2 -- use 2-space indents (size of an "indent")
o.expandtab   = true -- tab in insert mode inserts spaces
o.autoindent  = true
o.shiftround  = true -- >>/<< indents to nearest multiple of shiftwidth
o.fileformat  = "unix"

-- line wrap
o.wrap = false
o.textwidth = 0

-- backup files & undo
o.swapfile = false
o.backup   = false
-- enable undos to persist across sessions
o.undofile = true
local undo_dir = vim.fn.stdpath("state") .. "/undo"
o.undodir = undo_dir
vim.fn.mkdir(undo_dir, "p")
o.undolevels = 10000

-- search
o.hlsearch   = true
o.incsearch  = true
o.ignorecase = true
o.smartcase  = true
o.wrapscan   = false

-- colours
o.termguicolors = true
--o.background = "dark"

-- keep space below/above cursor
o.scrolloff = 10
o.sidescrolloff = 10

-- share OS clipboard
-- unnamedplus to use Linux selection clipboard
-- o.clipboard:append { 'unnamed', 'unnamedplus' }

o.conceallevel = 0
-- o.concealcursor = '' -- do not conceal cursorline

o.fillchars = {
    vert = "█", -- alternatives │
    -- fold = " ",
    -- eob = " ", -- suppress ~ at EndOfBuffer
    diff = "░", -- alternatives = ╱ ░ ─
    msgsep = "‾",
    -- foldopen = "▾",
    -- foldsep = "│",
    -- foldclose = "▸",
}
