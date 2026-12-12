return {
    "epwalsh/obsidian.nvim",
    opts = {
        completion = {
          nvim_cmp = false,
        },
        workspaces = {
            {
                name = "personal",
                path = "~/vaults/personal",
            },
            {
                name = "imperial",
                path = "~/vaults/imperial",
            },
        },
        ui = { 
            enable = false, 
            checkboxes = {
                -- NOTE: the 'char' value has to be a single character, and the highlight groups are defined.
                [" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
                ["x"] = { char = "", hl_group = "ObsidianDone" },
            },
        },
    },

}
