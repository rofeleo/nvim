vim.pack.add({
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/hedyhli/outline.nvim" },
    {
        src = "https://github.com/saghen/blink.cmp",
        version = "v1.6.0",
    },
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        version = "main",
    },
    { src = "https://github.com/projekt0n/github-nvim-theme" },
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
    { src = "https://github.com/powerman/ruscmd.nvim" },
    { src = "https://github.com/Wansmer/langmapper.nvim" },
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
    { src = "https://github.com/lervag/vimtex" },
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    { src = "https://github.com/projekt0n/github-nvim-theme" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
})


local function escape(str)
    local escape_chars = [[;,."|\]]
    return vim.fn.escape(str, escape_chars)
end

local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm]]
local ru = [[ёйцукенгшщзхъфывапролджэячсмить]]

local en_shift = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
local ru_shift = [[ËЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]

vim.opt.langmap = vim.fn.join({
    escape(ru_shift) .. ";" .. escape(en_shift),
    escape(ru) .. ";" .. escape(en),
}, ",")

local default_layout = [[ABCDEFGHIJKLMNOPQRSTUVWXYZ<>:"{}~abcdefghijklmnopqrstuvwxyz,.;'[]`]]

local russian_layout = [[ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯБЮЖЭХЪËфисвуапршолдьтщзйкыегмцчнябюжэхъё]]

-- Проверка длины таблиц
assert(
    vim.fn.strchars(default_layout) == vim.fn.strchars(russian_layout),
    "Langmapper: keyboard layout lengths do not match"
)

require("langmapper").setup({
    default_layout = default_layout,

    map_all_ctrl = true,
    hack_keymap = true,
    disable_hack_modes = { "i" },

    layouts = {
        ru = {
            id = "com.apple.keylayout.Russian",
            layout = russian_layout,
        },
    },
})


require("github-theme").setup({

    options = {

        transparent = false,

        terminal_colors = true,

        dim_inactive = false,

    },

})


require("mason").setup()

require("outline").setup({
    outline_window = {
        width = 40,
        relative_width = false,
    },

    outline_items = {
        show_symbol_details = false,
        show_symbol_lineno = true,
        auto_set_cursor = true,
    },

    symbol_folding = {
        autofold_depth = 1,
    },

    guides = {
        enabled = true,
    },
})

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

require("nvim-treesitter").setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})

require('render-markdown').setup({})

require("ruscmd").setup({
    -- Команды, доступные через русскую раскладку в Command-line mode
    cabbrev = {
        "bd",
        "bn",
        "q",
        "qa",
        "w",
        "wq",
        "wqa",
        "Explore",
        "Outline",
    },

    -- Поддержка пользовательских mappings
    map = {
        n = {
            -- Стандартные команды
            "Y",
            "gc",
            "gcc",
            "]d",
            "[d",
            "<C-W>d",
            "K",

            -- Твои mappings из keymap.lua
            "<leader>o",
            "<leader>e",
            "<leader>w",
            "<leader>q",
            "<leader>d",

            -- Навигация между окнами
            "<C-h>",
            "<C-j>",
            "<C-k>",
            "<C-l>",
        },

        x = {
            "Q",
            "gc",
        },

        o = {
            "gc",
        },
    },
})

require("luasnip.loaders.from_vscode").lazy_load()
require("telescope").setup()   
