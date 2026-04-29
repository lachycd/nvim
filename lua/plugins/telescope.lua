return {
    -- fuzzy finder for files, grep, buffers, and more
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim", -- lua utility library used by many plugins
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- native fzf sorter for faster telescope searches
        { "nvim-telescope/telescope-ui-select.nvim" }, -- uses telescope for neovim selection menus
        { "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font }, -- requires a nerd font, useful for getting pretty icons
    },
    config = function()
        require("telescope").setup {
            extensions = {
                ["ui-select"] = { require("telescope.themes").get_dropdown() },
            },
        }

        -- enable telescope extensions
        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")

        local builtin = require("telescope.builtin")
        vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
        vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
        vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
        vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
        vim.keymap.set({ "n", "v" }, "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
        vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
        vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
        vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
        vim.keymap.set("n", "<leader>s.", builtin.oldfiles, { desc = "[S]earch Recent Files ('.' for repeat)" })
        vim.keymap.set("n", "<leader>sc", builtin.commands, { desc = "[S]earch [C]ommands" })
        vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })

        -- override default behavior and theme when searching
        vim.keymap.set(
            "n",
            "<leader>/", 
            function()
                -- pass additional configuration to telescope to change the theme, layout, etc
                builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown {
                    winblend = 10,
                    previewer = false,
                })
            end,
            { desc = "[/] Fuzzily search in current buffer" }
        )

        -- pass additional configuration options
        vim.keymap.set(
            "n",
            "<leader>s/",
            function()
                builtin.live_grep {
                    grep_open_files = true,
                    prompt_title = "Live Grep in Open Files"
                }
            end,
            { desc = "[S]earch [/] in Open Files" }
        )

        -- shortcut for searching your neovim config files
        vim.keymap.set(
            "n",
            "<leader>sn",
            function()
                builtin.find_files { cwd = vim.fn.stdpath "config" }
            end,
            { desc = "[S]earch [N]eovim files" }
        )
    end,
}
