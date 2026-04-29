return {
    -- neovim file explorer with filesystem, buffers, and git status sources
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim", -- lua utility library used by many plugins
        "MunifTanjim/nui.nvim", -- ui component library for neovim plugins
        "nvim-tree/nvim-web-devicons", -- optional, file type icons for neovim plugins
    },
    lazy = false, -- neo-tree will lazily load itself
    init = function()
        -- disable netrw so neo-tree handles directory opens
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    keys = {
        { "<leader>ee", ":Neotree toggle<CR>",                 desc = "Toggle file tree" },
        { "<leader>eo", ":Neotree focus<CR>",                  desc = "Focus file tree" },
        { "<leader>er", ":Neotree reveal<CR>",                 desc = "Reveal current file in tree" },
        { "<leader>eg", ":Neotree float git_status<CR>",       desc = "Git status (float)" },
        { "<leader>eb", ":Neotree toggle buffers right<CR>",   desc = "Toggle buffers panel" },
        { "<leader>ec", function()
            vim.cmd("Neotree close buffers")
            vim.cmd("Neotree focus")
            for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
                vim.api.nvim_buf_delete(buf.bufnr, { force = true })
            end
        end, desc = "Close all buffers & focus tree" },
    },
    opts = {
        popup_border_style = "rounded",
        enable_git_status = true,
        enable_diagnostics = true,
        sort_case_insensitive = true,

        default_component_configs = {
            indent = {
                with_markers = true,
                with_expanders = true, -- arrows for collapsible dirs
            },
        },

        filesystem = {
            filtered_items = {
                visible = true,
                hide_dotfiles = false,
                hide_gitignored = false,
            },
            follow_current_file = {
                enabled = true, -- auto-reveal the file you're editing
                leave_dirs_open = false,
            },
            use_libuv_file_watcher = true, -- live update on external file changes
            group_empty_dirs = true, -- collapse `a/b/c` if only one child each
        },

        window = {
            position = "left",
            width = 35,
            mappings = {
                ["<space>"] = "none",       -- free up space, leader conflicts otherwise
                ["l"]       = "open",
                ["h"]       = "close_node",
                ["P"]       = { "toggle_preview", config = { use_float = true } },
                ["Y"]       = "copy_path_to_clipboard", -- defined below
                ["O"]       = "system_open", -- defined below
            },
        },

        buffers = {
            follow_current_file = { enabled = true },
            group_empty_dirs = true,
            show_unloaded = true,
        },

        commands = {
            -- open file with system default (macOS: `open`, Linux: `xdg-open`)
            system_open = function(state)
                local node = state.tree:get_node()
                local path = node:get_id()
                vim.fn.jobstart({ "open", path }, { detach = true })
            end,
            -- copy file path to system clipboard
            copy_path_to_clipboard = function(state)
                local node = state.tree:get_node()
                local path = node:get_id()
                vim.fn.setreg("+", path)
                vim.notify("Copied: " .. path)
            end,
        },

        event_handlers = {
            -- auto-close neo-tree when you open a file
            {
                event = "file_opened",
                handler = function()
                    require("neo-tree.command").execute({ action = "close" })
                end,
            },
        },
    },
}
