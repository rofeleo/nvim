require("github-theme").setup({

    options = {
        transparent = false,
        terminal_colors = true,
        dim_inactive = false,
    },

})

local function set_theme()
    local theme = vim.o.background == "light" and "github_light" or "github_dark_dimmed"
    if vim.g.colors_name ~= theme then
        vim.cmd.colorscheme(theme)
    end
end
set_theme()

local group = vim.api.nvim_create_augroup("UserTheme", { clear = true })
vim.api.nvim_create_autocmd("OptionSet", {
    group = group,
    pattern = "background",
    callback = set_theme,
})
