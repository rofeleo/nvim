require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<C-Space>"] = { "show", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = {
            "select_next",
            "snippet_forward",
            "fallback",
        },
        ["<S-Tab>"] = {
            "select_prev",
            "snippet_backward",
            "fallback",
        },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<Esc>"] = { "cancel", "fallback" },
    },
    sources = {
        default = {
            "lsp",
            "path",
            "buffer",
        },
    },
    snippets = {
        preset = "luasnip",
    },
})

require("luasnip.loaders.from_vscode").lazy_load()
