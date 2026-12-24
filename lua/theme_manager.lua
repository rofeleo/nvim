local M = {}

-- Set the colorscheme and its repository for each background.
M.config = {
    mode = "auto", -- "auto", "day" or "night"
    day = {
        scheme = "tokyonight-day",
        src = "https://github.com/folke/tokyonight.nvim",
    },
    night = {
        scheme = "tokyonight-night",
        src = "https://github.com/folke/tokyonight.nvim",
    },
}

-- For a built-in colorscheme, omit src.
-- A theme can also provide setup = function() ... end.

function M.packages()
    local packages, seen = {}, {}
    for _, theme in ipairs({ M.config.day, M.config.night }) do
        if theme.src and not seen[theme.src] then
            seen[theme.src] = true
            table.insert(packages, { src = theme.src })
        end
    end
    return packages
end

function M.setup()
    local mode = M.config.mode
    assert(mode == "auto" or mode == "day" or mode == "night", "Invalid theme mode")
    local applying, configured = false, {}

    local function apply()
        if applying then
            return
        end
        applying = true
        local ok, err = pcall(function()
            local background = mode == "auto" and vim.o.background
                or (mode == "day" and "light" or "dark")
            if mode ~= "auto" and vim.o.background ~= background then
                vim.o.background = background
            end
            local theme = background == "light" and M.config.day or M.config.night
            if theme.setup and not configured[theme] then
                theme.setup()
                configured[theme] = true
            end
            if vim.g.colors_name ~= theme.scheme then
                vim.cmd.colorscheme(theme.scheme)
            end
        end)
        applying = false
        if not ok then
            error(err)
        end
    end

    apply()
    local group = vim.api.nvim_create_augroup("UserTheme", { clear = true })
    if mode == "auto" then
        vim.api.nvim_create_autocmd("OptionSet", {
            group = group,
            pattern = "background",
            callback = function()
                if not applying then
                    vim.schedule(apply)
                end
            end,
        })
    end
end

return M
