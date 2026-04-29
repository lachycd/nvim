local servers = {
    "cssls",           -- css
    "emmet_ls",        -- emmet for html/blade/vue
    "gopls",           -- go
    "html",            -- html/blade
    "intelephense",    -- php
    "jsonls",          -- json
    "laravel_ls",      -- laravel
    "tailwindcss",     -- tailwind css
    "ts_ls",           -- typescript/javascript
    "vue_ls",          -- vue
}

return {
    -- Mason (LSP installer)
    {
        -- install and manage LSP servers and tools
        "williamboman/mason.nvim",
        opts = {},
    },

    -- Mason LSP bridge
    {
        -- bridges mason and nvim-lspconfig for auto-setup
        "williamboman/mason-lspconfig.nvim",
        opts = {
            ensure_installed = servers,
        },
    },

    -- LSP config
    {
        -- quickstart configs for Neovim's built-in LSP client
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.enable(servers)

            vim.api.nvim_create_autocmd('LspAttach', {
                group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
                callback = function(event)
                    local map = function(keys, func, desc, mode)
                        mode = mode or 'n'
                        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
                    end

                    local builtin = require("telescope.builtin")

                    -- rename the variable under your cursor
                    map('<leader>ln', vim.lsp.buf.rename, '[L]SP Re[n]ame')

                    -- execute a code action, cursor must be on top of the error or suggestion from LSP to activate
                    map('<leader>la', vim.lsp.buf.code_action, '[L]SP Goto Code [A]ction', { 'n', 'x' })

                    -- Goto Declaration
                    map('<leader>lD', vim.lsp.buf.declaration, '[L]SP Goto [D]eclaration')

                    -- find references for the word under your cursor
                    map('<leader>lr', builtin.lsp_references, '[L]SP Goto [R]eferences')

                    -- jump to the implementation of the word under your cursor
                    map('<leader>li', builtin.lsp_implementations, '[L]SP Goto [I]mplementation')

                    -- jump to the definition of the word under your cursor
                    -- to jump back, press <C-t>
                    map('<leader>ld', builtin.lsp_definitions, '[L]SP Goto [D]efinition')

                    -- fuzzy find all the symbols in your current document
                    -- symbols are things like variables, functions, types, etc
                    map('<leader>lod', builtin.lsp_document_symbols, '[L]SP [O]pen [D]ocument Symbols')

                    -- fuzzy find all the symbols in your current workspace
                    -- similar to document symbols, except searches over your entire project
                    map('<leader>low', builtin.lsp_dynamic_workspace_symbols, '[L]SP [O]pen [W]orkspace Symbols')

                    -- jump to the type of the word under your cursor
                    map('<leader>lt', builtin.lsp_type_definitions, '[L]SP Goto [T]ype Definition')

                    -- the following two autocommands are used to highlight references of the
                    -- word under your cursor when your cursor rests there for a little while
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
                        local highlight_augroup = vim.api.nvim_create_augroup('telescope-lsp-highlight', { clear = false })
                        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                            buffer = event.buf,
                            group = highlight_augroup,
                            callback = vim.lsp.buf.document_highlight,
                        })

                        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                            buffer = event.buf,
                            group = highlight_augroup,
                            callback = vim.lsp.buf.clear_references,
                        })

                        vim.api.nvim_create_autocmd('LspDetach', {
                            group = vim.api.nvim_create_augroup('telescope-lsp-detach', { clear = true }),
                            callback = function(event2)
                                vim.lsp.buf.clear_references()
                                vim.api.nvim_clear_autocmds { group = 'telescope-lsp-highlight', buffer = event2.buf }
                            end,
                        })
                    end

                    -- the following code creates a keymap to toggle inlay hints in your
                    -- code, if the language server you are using supports them
                    if client and client:supports_method('textDocument/inlayHint', event.buf) then
                        map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
                    end
                end,
            })
        end,
    },
}
