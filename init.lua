vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.g.vimtex_compiler_method = "generic"
vim.g.vimtex_compiler_generic = {
    command = "latexmk -xelatex -verbose -file-line-error -synctex=1 -interaction=nonstopmode $root",
}

vim.g.vimtex_view_method = "skim"
vim.g.vimtex_view_skim_sync = 1
vim.g.vimtex_view_skim_activate = 1
vim.g.vimtex_quickfix_mode = 0

require("plugins")
require("config")
require("keymap")
require("lsp")
