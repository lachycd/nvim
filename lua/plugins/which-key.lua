return {
    -- shows available keybindings in a popup
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "modern",
        icons = { mappings = vim.g.have_nerd_font }, -- requires nerd font
        spec = {
            { "<leader>e", group = "[E]xplorer" },
            { "<leader>s", group = "[S]earch", mode = { "n", "v" } },
            { "<leader>t", group = "[T]oggle" },
            { "<leader>h", group = "[H]arpoon", mode = { "n" } },
            { "<leader>g", group = "[G]it", mode = { "n", "v" } },
            { "<leader>l", group = "[L]SP Actions", mode = { "n" } },
            { "<leader>f", group = "[F]lash", mode = { "n", "x", "o" } },
            { "<leader>x", group = "[X] Trouble", mode = { "n", "v" } },
        },
    },
    keys = {
        {
            "<leader>?",
            function() require("which-key").show({ global = false }) end,
            desc = "Buffer Local Keymaps (which-key)",
        },
    },
}
