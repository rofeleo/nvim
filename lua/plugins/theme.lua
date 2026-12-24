require("github-theme").setup({

    options = {
        transparent = false,
        terminal_colors = true,
        dim_inactive = false,
    },

})

local function set_theme()
    if vim.o.background == "light" then
        vim.cmd.colorscheme("github_light")
    else
        vim.cmd.colorscheme("github_dark_dimmed")
    end
end
set_theme()

local group = vim.api.nvim_create_augroup("UserTheme", { clear = true })
vim.api.nvim_create_autocmd("OptionSet", {
    group = group,
    pattern = "background",
    callback = set_theme,
})
