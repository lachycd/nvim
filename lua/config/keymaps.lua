-- ===============
-- KEYMAPS
-- ===============

-- move between splits
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to below split" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to above split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

-- close current buffer
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Delete buffer" })

-- keep search results centered when jumping between matches
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- start editing using current word
vim.keymap.set("n", "<leader>S", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Substitute current word" })

-- move multiple lines with auto indenting
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- give copy to clipboard options in normal and visual modes
vim.keymap.set("n", "<leader>y", "\"+y", { desc = "Yank to clipboard" })
vim.keymap.set("v", "<leader>y", "\"+y", { desc = "Yank to clipboard" })
vim.keymap.set("n", "<leader>Y", "\"+Y", { desc = "Yank line to clipboard" })

-- set paste to not overwrite the clipboard
vim.keymap.set("x", "<leader>p", "\"_dP", { desc = "Paste without overwriting clipboard" })

-- when page jumping, keep the cursor in the middle
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Page up (centered)" })

-- this might cause mental health issues but...
-- vim.keymap.set("n", "<left>", "<cmd>echo 'Use h to move!!'<CR>", { desc = "Use h to move!!" })
-- vim.keymap.set("n", "<right>", "<cmd>echo 'Use l to move!!'<CR>", { desc = "Use l to move!!" })
-- vim.keymap.set("n", "<up>", "<cmd>echo 'Use k to move!!'<CR>", { desc = "Use k to move!!" })
-- vim.keymap.set("n", "<down>", "<cmd>echo 'Use j to move!!'<CR>", { desc = "Use j to move!!" })

-- never press capital Q
vim.keymap.set("n", "Q", "<nop>", { desc = "Disable Q" })
