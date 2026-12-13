return {
  "folke/snacks.nvim",
  opts = {
    image = {
      enabled = true,
      doc = {
        enabled = true,
        inline = true,
        conceal = function(_, type)
          return type == "math"
        end,
      },
      math = {
        enabled = true,
      },
    },
    picker = {
      enabled = true,
    },
    notifier = {
      enabled = true,
    },
    indent = {
      enabled = true,
      scope = {
        enabled = true,
      },
    },
  },
  keys = {
    -- Top Pickers & Explorer
    { "<leader>ff", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fs", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<leader>f:", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader>fn", function() Snacks.picker.notifications() end, desc = "Notification History" },
    { "<leader><leader>u", function() Snacks.picker.undo() end, desc = "Undo History" },
    -- find
    { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
    { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
    { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
    -- -- search
    { '<leader>f/', function() Snacks.picker.search_history() end, desc = "Search History" },
    { "<leader>f;", function() Snacks.picker.commands() end, desc = "Commands" },
    { "<leader>fd", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
    { "<leader>fD", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<leader>fh", function() Snacks.picker.highlights() end, desc = "Highlights" },
    { "<leader>fH", function() Snacks.picker.help() end, desc = "Help Pages" },
    { "<leader>fm", function() Snacks.picker.marks() end, desc = "Marks" },
    { "<leader>fq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
  },
}
