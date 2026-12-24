local group = vim.api.nvim_create_augroup("UserSettings", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "cpp", "c", "objc", "objcpp" },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
    end,
})
