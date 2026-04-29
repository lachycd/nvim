return {
    -- shows error messages directly in your code
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    config = function()
        require("tiny-inline-diagnostic").setup({
            preset = "modern",
        })
        vim.diagnostic.config({ virtual_text = false })
    end,
}
