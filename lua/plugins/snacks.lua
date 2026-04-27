return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        animate = {
            duration = 10,
            easing = "inBounce",
        },

        bigfile = { enabled = true },
        dashboard = { enabled = true },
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
        { "<leader>tt", function() Snacks.terminal.toggle() end, desc = "Toggle Terminal"},
    },
}
