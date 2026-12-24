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
