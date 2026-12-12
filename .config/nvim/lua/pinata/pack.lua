local function github(repo, branch)
    return {
        src = "https://github.com/" .. repo,
        name = repo:match("[^/]+$"),
        version = branch,
    }
end

local plugins = {
    github("nvim-treesitter/nvim-treesitter", "main"),
    github("rafamadriz/friendly-snippets", "main"),
    github("saghen/blink.lib", "main"),
    github("saghen/blink.cmp", "main"),
    github("sindrets/diffview.nvim", "main"),
    github("j-hui/fidget.nvim", "main"),
    github("folke/flash.nvim", "main"),
    github("tpope/vim-fugitive", "master"),
    github("lewis6991/gitsigns.nvim", "main"),
    github("chrishrb/gx.nvim", "main"),
    github("ThePrimeagen/harpoon", "harpoon2"),
    github("folke/lazydev.nvim", "main"),
    github("EdenEast/nightfox.nvim", "main"),
    github("nvim-lualine/lualine.nvim", "master"),
    github("mason-org/mason.nvim", "main"),
    github("mason-org/mason-lspconfig.nvim", "main"),
    github("neovim/nvim-lspconfig", "master"),
    github("echasnovski/mini.nvim", "main"),
    github("nvim-lua/plenary.nvim", "master"),
    github("epwalsh/obsidian.nvim", "main"),
    github("nvim-tree/nvim-web-devicons", "master"),
    github("stevearc/conform.nvim", "master"),
    github("mfussenegger/nvim-lint", "master"),
    github("stevearc/oil.nvim", "master"),
    github("hiphish/rainbow-delimiters.nvim", "master"),
    github("lewis6991/async.nvim", "main"),
    github("ThePrimeagen/refactoring.nvim", "master"),
    github("MeanderingProgrammer/render-markdown.nvim", "main"),
    github("folke/snacks.nvim", "main"),
    github("kylechui/nvim-surround", "main"),
    github("folke/todo-comments.nvim", "main"),
    github("nvim-treesitter/nvim-treesitter-context", "master"),
    github("nvim-treesitter/nvim-treesitter-textobjects", "main"),
    github("Wansmer/treesj", "main"),
    github("folke/trouble.nvim", "main"),
    github("mbbill/undotree", "master"),
    github("tpope/vim-sleuth", "master"),
    github("lervag/vimtex", "master"),
}

local plugin_dir = vim.fn.stdpath("config") .. "/lua/pinata/plugins"
local modules = {}

for file in vim.fs.dir(plugin_dir) do
    if file:match("%.lua$") then
        local name = file:gsub("%.lua$", "")
        modules[#modules + 1] = {
            name = name,
            specs = require("pinata.plugins." .. name),
        }
    end
end

table.sort(modules, function(a, b)
    return a.name < b.name
end)

local function each_spec(specs, callback)
    if type(specs) ~= "table" then
        return
    end
    if type(specs[1]) == "string" then
        callback(specs)
        return
    end
    for _, spec in ipairs(specs) do
        if type(spec) == "table" then
            callback(spec)
        end
    end
end

for _, module in ipairs(modules) do
    each_spec(module.specs, function(spec)
        if spec.init then
            spec.init()
        end
    end)
end

vim.pack.add(plugins, { confirm = false, load = true })

local function configure(spec)
    if type(spec.config) == "function" then
        spec.config(spec, spec.opts)
    elseif spec.config == true or spec.opts ~= nil then
        local name = spec[1]:match("[^/]+$")
        local module = spec.main or name:gsub("%.nvim$", "")
        local opts = type(spec.opts) == "function" and spec.opts(spec) or (spec.opts or {})
        require(module).setup(opts)
    end

    local keys = type(spec.keys) == "function" and spec.keys() or spec.keys
    for _, mapping in ipairs(keys or {}) do
        local options = vim.tbl_extend("force", {}, mapping)
        options[1], options[2], options[3], options.mode = nil, nil, nil, nil
        vim.keymap.set(mapping.mode or "n", mapping[1], mapping[2] or mapping[3], options)
    end
end

for _, module in ipairs(modules) do
    each_spec(module.specs, configure)
end
