return {
    -- highlights TODO, FIX, HACK, etc. in comments
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" }, -- lua utility library used by many plugins
    opts = { signs = false },
}
