local M = {}

-- Choose installed colorschemes by name.
M.config = {
    mode = "auto", -- "auto", "day" or "night"
    day = "catppuccin-latte",
    night = "catppuccin-mocha",
}

function M.setup()
    local mode = M.config.mode
    assert(mode == "auto" or mode == "day" or mode == "night", "Invalid theme mode")
    local applying, manual = false, false
    local managed_scheme

    local function apply()
        if applying or manual then
            return
        end
        applying = true
        local ok, err = pcall(function()
            local background = mode == "auto" and vim.o.background
                or (mode == "day" and "light" or "dark")
            if mode ~= "auto" and vim.o.background ~= background then
                vim.o.background = background
            end
            local scheme = background == "light" and M.config.day or M.config.night
            if vim.g.colors_name ~= scheme then
                vim.cmd.colorscheme(scheme)
            end
            managed_scheme = scheme
        end)
        applying = false
        if not ok then
            error(err)
        end
    end

    apply()
    local group = vim.api.nvim_create_augroup("UserTheme", { clear = true })
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        callback = function(args)
            if not applying and args.match ~= managed_scheme then
                manual = true
            end
        end,
    })

    vim.api.nvim_create_user_command("ThemeReset", function()
        manual = false
        apply()
    end, { desc = "Restore the configured theme" })

    if mode == "auto" then
        vim.api.nvim_create_autocmd("OptionSet", {
            group = group,
            pattern = "background",
            callback = function()
                if not applying and not manual then
                    vim.schedule(apply)
                end
            end,
        })
    end
end

return M
