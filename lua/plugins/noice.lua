return {
    -- replaces cmdline, messages, and popupmenu UI
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
        "MunifTanjim/nui.nvim", -- UI component library for neovim plugins
        "rcarriga/nvim-notify", -- optional, pretty animated notification popups
    },
    opts = {
        lsp = {
            override = {
                ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                ["vim.lsp.util.stylize_markdown"] = true,
            },
        },
        presets = {
            bottom_search = true,          -- classic bottom cmdline for search
            command_palette = true,        -- cmdline and popupmenu together
            long_message_to_split = true,  -- long messages go to a split
        },
    },
}
