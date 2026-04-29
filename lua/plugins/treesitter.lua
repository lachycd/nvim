local languages = {
    "bash",
    "css",
    "go",
    "html",
    "javascript",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "php",
    "regex",
    "typescript",
    "vim",
    "vue",
}

return {
    -- syntax highlighting and code parsing via tree-sitter
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            install_dir = vim.fn.stdpath("data") .. "/site",
        })
        require("nvim-treesitter").install(languages)
    end,
}
