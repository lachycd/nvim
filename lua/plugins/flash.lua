return {
    -- jump anywhere on screen with labeled search
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
        { "<leader>fj", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "[F]lash [J]ump" },
        { "<leader>ft", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "[F]lash [T]reesitter" },
        { "<leader>fr", mode = "o", function() require("flash").remote() end, desc = "[F]lash [R]emote" },
        { "<leader>fT", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "[F]lash [T]reesitter Search" },
        { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
}
