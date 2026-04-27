return {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    version = "*",
    config = function()
        local bufferline = require('bufferline')
        bufferline.setup {
            options = {
                mode = "tabs",
                seperator_style = "thick",
                style_preset = bufferline.style_preset.minimal, -- or bufferline.style_preset.minimal,
                buffer_close_icon = '󰅖',
                modified_icon = '● ',
                close_icon = ' ',
                left_trunc_marker = ' ',
                right_trunc_marker = ' ',
                indicator = {
                    style = 'underline'
                },
            }
        }
    end,
}

