-- ============
-- OPTIONS
-- ============

-- Leader keys
vim.g.mapleader = " " -- set space as the leader key for custom mappings
vim.g.maplocalleader = " " -- set space as the local leader key for buffer-local mappings

-- Custom
vim.g.have_nerd_font = true -- enable nerd font icons across plugins

-- Line numbers
vim.opt.number = true -- show absolute line numbers
vim.opt.relativenumber = true -- show relative line numbers

-- Indentation
vim.opt.tabstop = 4 -- sets how many spaces a tab character displays
vim.opt.softtabstop = 4 -- sets how many spaces the tab key inserts in insert mode
vim.opt.shiftwidth = 4 -- number of spaces for each indentation level
vim.opt.expandtab = true -- convert tabs to spaces
vim.opt.breakindent = true -- wrapped lines preserve indentation

-- Search
vim.opt.hlsearch = false -- don't highlight all search matches
vim.opt.incsearch = true -- show search matches as you type
vim.opt.ignorecase = true -- ignore case in search patterns
vim.opt.smartcase = true -- override ignorecase if pattern contains uppercase

-- Display
vim.opt.termguicolors = true -- enable 24-bit RGB colors in the terminal
vim.opt.wrap = false -- don't wrap long lines
vim.opt.colorcolumn = "120" -- draws a vertical line at a specific column to mark a line length guide
vim.opt.scrolloff = 8 -- sets minimum number of lines visible above and below the cursor when scrolling
vim.opt.signcolumn = "yes" -- keep signcolumn on by default
vim.opt.cursorline = true -- show which line cursor is on
vim.opt.list = true -- display invisible characters
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" } -- defines what symbols represent each invisible character
vim.opt.title = true

-- Splits
vim.opt.splitright = true -- new splits should be to the right
vim.opt.splitbelow = true -- new splits should be below

-- Files and backups
vim.opt.autoread = true -- automatically reload files changed outside of Neovim
vim.opt.swapfile = false -- don't create swap files
vim.opt.backup = false -- don't create backup files before overwriting
vim.opt.undofile = true -- persist undo history to disk between sessions
local undodir = os.getenv("HOME") .. "/.config/nvim/undo"
if not vim.loop.fs_stat(undodir) then
    vim.fn.mkdir(undodir, "p")
end
vim.opt.undodir = undodir -- directory to store undo files

-- Performance
vim.opt.updatetime = 50 -- time in ms before CursorHold event triggers (affects plugins)
vim.opt.timeoutlen = 300 -- decrease mapped sequence wait time

-- Behaviour
vim.opt.confirm = true -- ask to save instead of blocking quit

-- Disabled providers
vim.g.loaded_node_provider = 0 -- disable Node.js provider
vim.g.loaded_perl_provider = 0 -- disable Perl provider
vim.g.loaded_python3_provider = 0 -- disable Python 3 provider
vim.g.loaded_ruby_provider = 0 -- disable Ruby provider
