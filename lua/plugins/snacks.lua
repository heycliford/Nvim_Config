return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        bigfile = { enabled = true },
        dashboard = {
            sections = {
                { section = "header" },
                { section = "keys", gap = 1, padding = 1},
                { pane = 2, section = "terminal", cmd = "cowthink Hmm...", indent = 10, height = 8, padding = 1},
                { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                { section = "startup" },
            },
        },
        explorer = { enabled = true },
        indent = { enabled = true },
        input = { enabled = true },
        picker = { enabled = true },
        notifier = { enabled = true },
        quickfile = { enabled = true },
        scope = { enabled = true },
        scroll = { enabled = true },
        statuscolumn = { enabled = true },
        toggle = {},
        terminal = { enabled = true },
        win = { enabled = true },
        words = { enabled = true },
    },
    keys = {
        -- Explorer
        {"<leader>e", function() Snacks.explorer.open() end, desc = "Open Snacks Explorer"},
        -- Picker
        -- See docs for explorer keymaps
        { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
        { "<leader>b", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<leader>g", function() Snacks.picker.grep() end, desc = "Grep" },
        -- Terminal
        { "<leader>tt", function() Snacks.terminal.open() end, desc = "Toggle Terminal"},
    },
}
