local function project_dirs()
    local markers = { ".git", "_darcs", ".hg", ".bzr", ".svn", "package.json", "Makefile" }
    local projects = {}

    for _, file in ipairs(vim.v.oldfiles) do
        local dir = vim.fn.fnamemodify(file, ":p:h")
        local root = vim.fs.root(dir, markers)
        if root then
            projects[root] = true
        end
    end

    if vim.fn.executable("fd") ~= 1 then
        vim.notify("fd is required to search ~/dev and ~/projects for projects", vim.log.levels.WARN)
    else
        local pattern = "{" .. table.concat(markers, ",") .. "}"
        for _, directory in ipairs({ "~/dev", "~/projects" }) do
            local path = vim.fn.expand(directory)
            if vim.fn.isdirectory(path) == 1 then
                local found = vim.fn.systemlist({
                    "fd",
                    "--hidden",
                    "--type",
                    "file",
                    "--type",
                    "symlink",
                    "--type",
                    "directory",
                    "--max-depth",
                    "2",
                    "--follow",
                    "--absolute-path",
                    "--glob",
                    pattern,
                    path,
                })
                if vim.v.shell_error ~= 0 then
                    vim.notify("fd failed while searching for projects in " .. path, vim.log.levels.WARN)
                else
                    for _, marker in ipairs(found) do
                        projects[vim.fs.dirname(marker)] = true
                    end
                end
            end
        end
    end

    local result = {}
    for path in pairs(projects) do
        result[#result + 1] = path
    end
    table.sort(result)
    return result
end

local function pick_project()
    local projects = project_dirs()
    if #projects == 0 then
        vim.notify("No projects found", vim.log.levels.INFO)
        return
    end

    require("fzf-lua").fzf_exec(projects, {
        prompt = "Projects> ",
        actions = {
            ["enter"] = function(selected)
                local path = selected[1]
                if not path then
                    return
                end

                vim.schedule(function()
                    vim.api.nvim_cmd({ cmd = "tcd", args = { path } }, {})
                    require("fzf-lua").files({ cwd = path })
                end)
            end,
        },
    })
end

return {
    "ibhagwan/fzf-lua",
    config = function()
        require("fzf-lua").setup({
            keymap = {
                fzf = {
                    ["ctrl-q"] = "select-all+accept",
                },
            },
            winopts = {
                border = "single",
                hls = {
                    normal = "FzfLuaNormal",
                    border = "FzfLuaBorder",
                    preview_normal = "FzfLuaNormal",
                    preview_border = "FzfLuaBorder",
                },
                preview = { border = "single" },
            },
            fzf_colors = {
                ["bg"] = { "bg", "FzfLuaNormal" },
                ["hl"] = { "bg", "IncSearch" },
                ["hl+"] = { "bg", "IncSearch" },
            },
        })
    end,
    keys = {
        { "<leader>ff", function() require("fzf-lua").files() end, desc = "Find Files" },
        { "<leader>fb", function() require("fzf-lua").buffers() end, desc = "Buffers" },
        { "<leader>fs", function() require("fzf-lua").live_grep() end, desc = "Grep" },
        { "<leader>f:", function() require("fzf-lua").command_history() end, desc = "Command History" },
        { "<leader><leader>u", function() require("fzf-lua").undotree() end, desc = "Undo History" },
        { "<leader>fc", function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
        { "<leader>fg", function() require("fzf-lua").git_files() end, desc = "Find Git Files" },
        { "<leader>fp", pick_project, desc = "Projects" },
        { "<leader>fr", function() require("fzf-lua").resume() end, desc = "Resume" },
        { "<leader>f/", function() require("fzf-lua").search_history() end, desc = "Search History" },
        { "<leader>f;", function() require("fzf-lua").commands() end, desc = "Commands" },
        { "<leader>fd", function() require("fzf-lua").diagnostics_document() end, desc = "Buffer Diagnostics" },
        { "<leader>fD", function() require("fzf-lua").diagnostics_workspace() end, desc = "Diagnostics" },
        { "<leader>fh", function() require("fzf-lua").highlights() end, desc = "Highlights" },
        { "<leader>fH", function() require("fzf-lua").helptags() end, desc = "Help Pages" },
        { "<leader>fm", function() require("fzf-lua").marks() end, desc = "Marks" },
        { "<leader>fq", function() require("fzf-lua").quickfix() end, desc = "Quickfix List" },
    },
}
