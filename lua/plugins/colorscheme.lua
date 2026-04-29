return {
    -- clean, dark colorscheme with vibrant colors
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd("colorscheme tokyonight-night")
    end
}
