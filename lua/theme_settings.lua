return {
    -- Choose a theme from the table below.
    active = "github",

    -- "auto" follows Neovim's background. You can also use "light" or "dark".
    mode = "auto",

    themes = {
        github = {
            src = "https://github.com/projekt0n/github-nvim-theme",
            light = "github_light",
            dark = "github_dark_dimmed",
            setup = function()
                require("github-theme").setup({
                    options = {
                        transparent = false,
                        terminal_colors = true,
                        dim_inactive = false,
                    },
                })
            end,
        },
        tokyonight = {
            src = "https://github.com/folke/tokyonight.nvim",
            light = "tokyonight-day",
            dark = "tokyonight-night",
            setup = function()
                require("tokyonight").setup({
                    style = "night",
                    light_style = "day",
                })
            end,
        },
    },
}
