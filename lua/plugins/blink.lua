return {
    -- fast async completion engine
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" }, -- community snippet collection for many languages
    version = "*",
    opts = {
        appearance = { nerd_font_variant = 'mono' },
        completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 500 },
        },
        keymap = { preset = "default" },
        signature = { enabled = true },
        snippets = { preset = "default" },
        sources = {
            default = { "lsp", "path", "snippets" },
        },
    },
}
