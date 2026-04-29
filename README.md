# nvim

My Neovim configuration built with Lua and [lazy.nvim](https://github.com/folke/lazy.nvim).

## Requirements

- Neovim >= 0.10
- [Nerd Font](https://www.nerdfonts.com/) (for icons)
- `git`, `make`, `ripgrep`, `wget`

## Installation

```bash
git clone https://github.com/lachycd/nvim.git ~/.config/nvim
```

Open Neovim and lazy.nvim will automatically install all plugins on first launch.

## Structure

```
init.lua                        -- Entry point
lua/
  config/
    options.lua                 -- Editor settings
    keymaps.lua                 -- Key mappings
    autocmds.lua                -- Autocommands
    lazy.lua                    -- Plugin manager bootstrap
  plugins/
    blink.lua                   -- Completion engine
    colorscheme.lua             -- Tokyo Night (night) theme
    flash.lua                   -- Jump anywhere with labeled search
    gitsigns.lua                -- Git gutter signs and blame
    harpoon.lua                 -- Quick file bookmarking
    lsp.lua                     -- LSP servers, Mason, and keymaps
    lualine.lua                 -- Statusline
    mini-pairs.lua              -- Auto-close brackets and quotes
    neo-tree.lua                -- File explorer sidebar
    noice.lua                   -- UI for cmdline, messages, and popups
    telescope.lua               -- Fuzzy finder
    tiny-inline-diagnostic.lua  -- Inline diagnostic messages
    todo-comments.lua           -- Highlight TODO/FIX/HACK comments
    treesitter.lua              -- Syntax highlighting
    trouble.lua                 -- Diagnostics and quickfix list
    which-key.lua               -- Keymap hints popup
    indent-blackline.lua        -- Indent guide lines
    vim-be-good.lua             -- Vim motions practice game
```

## LSP Servers

Managed by Mason, configured in `lsp.lua`:

- cssls, emmet_ls, gopls, html, intelephense, jsonls, laravel_ls, tailwindcss, ts_ls, vue_ls

## Key Mappings

Leader key is `<Space>`.

### General

| Key | Mode | Action |
|-----|------|--------|
| `<C-h/j/k/l>` | n | Move between splits |
| `<C-d>` / `<C-u>` | n | Page down/up (centered) |
| `n` / `N` | n | Next/prev search result (centered) |
| `J` / `K` | v | Move selection down/up |
| `<leader>y` | n, v | Yank to system clipboard |
| `<leader>Y` | n | Yank line to system clipboard |
| `<leader>p` | x | Paste without overwriting clipboard |
| `<leader>S` | n | Substitute current word |
| `<leader>bd` | n | Delete buffer |
| `Q` | n | Disabled |

### Search (Telescope)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>sf` | n | Find files |
| `<leader>sg` | n | Live grep |
| `<leader>sw` | n, v | Grep current word |
| `<leader>sh` | n | Search help tags |
| `<leader>sk` | n | Search keymaps |
| `<leader>sd` | n | Search diagnostics |
| `<leader>sr` | n | Resume last search |
| `<leader>ss` | n | Search telescope builtins |
| `<leader>sc` | n | Search commands |
| `<leader>s.` | n | Recent files |
| `<leader>s/` | n | Live grep in open files |
| `<leader>sn` | n | Search neovim config files |
| `<leader>/` | n | Fuzzy search current buffer |
| `<leader><leader>` | n | Find open buffers |

### LSP

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ld` | n | Go to definition |
| `<leader>lr` | n | Go to references |
| `<leader>li` | n | Go to implementation |
| `<leader>lt` | n | Go to type definition |
| `<leader>lod` | n | Document symbols |
| `<leader>low` | n | Workspace symbols |
| `<leader>ln` | n | Rename |
| `<leader>la` | n, x | Code action |
| `<leader>lD` | n | Go to declaration |
| `<leader>th` | n | Toggle inlay hints |

### Git (Gitsigns)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>gb` | n | Blame current line |
| `<leader>gd` | n | Diff current file |
| `<leader>tb` | n | Toggle inline line blame |

### Harpoon

| Key | Mode | Action |
|-----|------|--------|
| `<leader>hh` | n | Toggle harpoon menu |
| `<leader>ha` | n | Add file to harpoon |
| `<leader>1-9, 0` | n | Jump to harpoon file 1-10 |
| `<leader>hp` | n | Previous harpoon file |
| `<leader>hn` | n | Next harpoon file |

### Trouble

| Key | Mode | Action |
|-----|------|--------|
| `<leader>xx` | n | Toggle diagnostics |
| `<leader>xX` | n | Toggle buffer diagnostics |
| `<leader>xs` | n | Toggle symbols |
| `<leader>xl` | n | Toggle LSP references |
| `<leader>xL` | n | Toggle location list |
| `<leader>xQ` | n | Toggle quickfix list |

### Explorer (Neo-tree)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ee` | n | Toggle file tree |
| `<leader>eo` | n | Focus file tree |
| `<leader>er` | n | Reveal current file in tree |
| `<leader>eg` | n | Git status (float) |
| `<leader>eb` | n | Toggle buffers panel |
| `<leader>ec` | n | Close all buffers & focus tree |

In-tree mappings:

| Key | Action |
|-----|--------|
| `l` | Open file/directory |
| `h` | Close node |
| `P` | Toggle float preview |
| `Y` | Copy path to clipboard |
| `O` | Open with system default |

### Flash

| Key | Mode | Action |
|-----|------|--------|
| `<leader>fj` | n, x, o | Flash jump |
| `<leader>ft` | n, x, o | Flash treesitter select |
| `<leader>fr` | o | Flash remote (act on target, stay put) |
| `<leader>fT` | o, x | Flash treesitter search |
| `<c-s>` | c | Toggle flash labels in search |

### Which Key

| Key | Mode | Action |
|-----|------|--------|
| `<leader>?` | n | Show buffer-local keymaps |

## Inspiration

- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) — starting point for structure and plugin choices
- [ThePrimeagen](https://github.com/theprimeagen) — keymaps and workflow ideas
