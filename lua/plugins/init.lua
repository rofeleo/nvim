local settings = require("theme_settings")
local theme = assert(settings.themes[settings.active], "Unknown theme: " .. settings.active)

local packages = {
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
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
    { src = "https://github.com/powerman/ruscmd.nvim" },
    { src = "https://github.com/Wansmer/langmapper.nvim" },
    { src = "https://github.com/lervag/vimtex" },
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/akinsho/bufferline.nvim" },
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    { src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
}

if theme.src then
    table.insert(packages, { src = theme.src })
end

vim.pack.add(packages)

require("plugins.language")
require("plugins.theme")
require("plugins.completion")
require("plugins.treesitter")
require("plugins.mason")
require("plugins.outline")
require("plugins.markdown")
require("plugins.telescope")

require("plugins.ui")
