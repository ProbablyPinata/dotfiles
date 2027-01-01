local km = vim.keymap
local g = vim.g
-- local cmd = vim.cmd

g.mapleader = ' '
g.maplocalleader = '\\'

-- NORMAL/VISUAL
-- centre when cycling; zv opens folds, zz centres the cursor
km.set("n", "n", "nzzzv")
km.set("n", "N", "Nzzzv")
km.set("n", "<C-o>", "<C-o>zvzz")
km.set("n", "<C-i>", "<C-i>zvzz")

km.set("n", "<M-h>", "<C-w>10<")
km.set("n", "<M-l>", "<C-w>10>")
km.set("n", "<M-k>", "<C-w>10-")
km.set("n", "<M-j>", "<C-w>10+")

-- quickfix
km.set("n", "<leader>qn", "<cmd>cnext<CR>", { silent = true })
km.set("n", "<leader>qp", "<cmd>cprev<CR>", { silent = true })

km.set("n", "gx", function()
    local line = vim.api.nvim_get_current_line()
    local cursor = vim.fn.col(".")
    local from = 1

    while true do
        local start_pos, end_pos = line:find("[%a][%w+.-]*://[^%s<>\"']+", from)
        local www_start, www_end = line:find("www%.[^%s<>\"']+", from)
        if www_start and (not start_pos or www_start < start_pos) then
            start_pos, end_pos = www_start, www_end
        end
        if not start_pos then
            break
        end

        if cursor >= start_pos and cursor <= end_pos then
            local url = line:sub(start_pos, end_pos)
            url = url:gsub("[.,;!?]+$", "")

            for _, pair in ipairs({ { "(", ")" }, { "[", "]" }, { "{", "}" } }) do
                local open, close = pair[1], pair[2]
                while url:sub(-1) == close
                    and select(2, url:gsub("%" .. open, "")) < select(2, url:gsub("%" .. close, ""))
                do
                    url = url:sub(1, -2)
                end
            end

            if url:match("^www%.") then
                url = "https://" .. url
            end
            vim.ui.open(url)
            return
        end

        from = end_pos + 1
    end

    vim.notify("No web URL under cursor", vim.log.levels.WARN)
end, { desc = "Open URL under cursor" })


km.set("n", "<C-j>", "<cmd>cnext<cr>")
km.set("n", "<C-k>", "<cmd>cprev<cr>")
km.set("n", "<leader>wh", "<C-w>h", { desc = "Focus left window" })
km.set("n", "<leader>wj", "<C-w>j", { desc = "Focus window below" })
km.set("n", "<leader>wk", "<C-w>k", { desc = "Focus window above" })
km.set("n", "<leader>wl", "<C-w>l", { desc = "Focus right window" })
km.set("n", "<leader>wo", "<C-w>o", { desc = "Focus current window" })

km.set("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })
km.set("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })

-- Move visual region up/down
-- km.set("v", "<C-J>", ":move '>+1<CR>gv=gv")
-- km.set("v", "<C-K>", ":move '<-2<CR>gv=gv")

-- centre cursor when scrolling
km.set("n", "<C-d>", "<C-d>zz")
km.set("n", "<C-u>", "<C-u>zz")

-- copy/paste with OS clipboard
km.set("n", "<leader>c", '"+y')
km.set("n", "<leader>v", '"+p')
km.set("v", "<leader>c", '"+y')
km.set("v", "<leader>v", '"+p')


-- Exit terminal mode with <Esc><Esc>, to not clash with zmx detach
km.set("t", "<Esc><Esc>", "<C-\\><C-n>")

-- INSERT

-- <leader>...
-- these are mostly populated by plugins

-- a 
-- b
-- c OS copy
-- d Obsi[D]ian
-- e oil (explore)
-- f snacks.picker (find...)
-- g git (gitsigns/diffview), lsp goto (definition, references)
-- h harpoon
-- i img-clip
-- j mini.splitjoin
-- k
-- l
-- m
-- n
-- o Org-Mode
-- p Project
-- q
-- r
-- s
-- t
-- u Snacks undo history
-- v OS paste
-- w window navigation (h/j/k/l)
-- x 
-- y
-- z
--

-- <leader><leader>
-- a 
-- b
-- c color highlighting
-- d 
-- e
-- f 
-- g
-- h 
-- i
-- j
-- k
-- l
-- m
-- n
-- o
-- p
-- q
-- r
-- s
-- t 
-- u
-- v
-- w
-- x 
-- y
-- z
