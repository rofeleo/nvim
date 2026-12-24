local settings = require("theme_settings")
local theme = assert(settings.themes[settings.active], "Unknown theme: " .. settings.active)
assert(
    settings.mode == "auto" or settings.mode == "light" or settings.mode == "dark",
    "Theme mode must be auto, light or dark"
)

if theme.setup then
    theme.setup()
end

local applying = false

local function apply_theme()
    if applying then
        return
    end

    applying = true
    local ok, err = pcall(function()
        if settings.mode ~= "auto" then
            vim.o.background = settings.mode
        end
        local scheme = vim.o.background == "light" and theme.light or theme.dark
        if vim.g.colors_name ~= scheme then
            vim.cmd.colorscheme(scheme)
        end
    end)
    applying = false
    if not ok then
        error(err)
    end
end

apply_theme()

local group = vim.api.nvim_create_augroup("UserTheme", { clear = true })
if settings.mode == "auto" then
    vim.api.nvim_create_autocmd("OptionSet", {
        group = group,
        pattern = "background",
        callback = function()
            if not applying then
                vim.schedule(apply_theme)
            end
        end,
    })
end
