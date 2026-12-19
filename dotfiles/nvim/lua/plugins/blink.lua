
-- Blink completion

vim.pack.add({
    {
        src = "https://github.com/Saghen/blink.cmp",
        version = "v1.10.2",
    },
})

require("blink.cmp").setup({
    keymap = {
    preset = "none",

    ["<CR>"] = { "select_and_accept", "fallback" },
    ["<C-n>"] = { "select_next", "fallback" },
    ["<C-p>"] = { "select_prev", "fallback" },
},

    appearance = {
        nerd_font_variant = "mono",
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 500,
        },
    },

    sources = {
        default = { "lsp", "path", "buffer" },
    },

    fuzzy = {
        implementation = "prefer_rust_with_warning",
    },
})
