return {
    -- git hunk indicators, blame, and staging in gutter
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts = {
        signs = {
            add          = { text = "+" },
            change       = { text = "~" },
            delete       = { text = "_" },
            topdelete    = { text = "‾" },
            changedelete = { text = "~" },
            untracked    = { text = "┆" },
        },
        current_line_blame = false, -- toggle with "<leader>tb"
        on_attach = function(bufnr)
            local gs = require("gitsigns")

            -- shows full git blame for the current line in a popup (who changed it, when, commit message)
            vim.keymap.set("n", "<leader>gb", function() gs.blame_line({ full = true }) end, { buffer = bufnr, desc = "[B]lame Line" })
            
            -- opens a diff view comparing the current file against the git index (unstaged changes)
            vim.keymap.set("n", "<leader>gd", gs.diffthis, { buffer = bufnr, desc = "[D]iff This" })

            -- toggles inline git blame at the end of the current line (shows who last changed each line as you move around)
            vim.keymap.set("n", "<leader>tb", gs.toggle_current_line_blame, { buffer = bufnr, desc = "[T]oggle Line [B]lame" })
        end,
    },
}
