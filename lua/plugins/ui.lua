require("nvim-web-devicons").setup()

require("gitsigns").setup({
    signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
    },
})

require("lualine").setup({
    options = {
        theme = "auto",
        globalstatus = true,
    },
    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "diagnostics", "lsp_status", "encoding", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
})

local function is_file_buffer(buf)
    return vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buftype == ""
        and vim.bo[buf].filetype ~= "netrw"
        and vim.api.nvim_buf_get_name(buf) ~= ""
end

local tab_group = vim.api.nvim_create_augroup("UserTabFile", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "TabEnter" }, {
    group = tab_group,
    callback = function()
        local buf = vim.api.nvim_get_current_buf()
        if is_file_buffer(buf) then
            vim.t.user_file_buffer = buf
        end
    end,
})

local bufferline = require("bufferline")
local bufferline_config = {
    options = {
        mode = "tabs",
        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,
        always_show_bufferline = false,
        themable = false,
        name_formatter = function(tab)
            if vim.bo[tab.bufnr].filetype ~= "Outline" then
                return tab.name
            end

            local ok, last = pcall(vim.api.nvim_tabpage_get_var, tab.tabnr, "user_file_buffer")
            if ok and vim.tbl_contains(tab.buffers, last) and is_file_buffer(last) then
                return vim.fs.basename(vim.api.nvim_buf_get_name(last))
            end

            for _, buf in ipairs(tab.buffers) do
                if is_file_buffer(buf) then
                    return vim.fs.basename(vim.api.nvim_buf_get_name(buf))
                end
            end
            return tab.name
        end,
    },
}

bufferline.setup(bufferline_config)

local group = vim.api.nvim_create_augroup("UserBufferlineRefresh", { clear = true })
vim.api.nvim_create_autocmd("UIEnter", {
    group = group,
    once = true,
    callback = function()
        -- Recalculate highlights after the UI has attached.
        vim.schedule(function()
            bufferline.setup(bufferline_config)
            vim.cmd("redraw!")
        end)
    end,
})
vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = function()
        vim.schedule(function()
            vim.cmd("redrawtabline")
        end)
    end,
})

require("ibl").setup({
    indent = { char = "│" },
    scope = { enabled = true, show_start = false, show_end = false },
})

require("snacks").setup({
    dashboard = {
        enabled = true,
        sections = {
            { section = "header" },
            { section = "keys", gap = 1, padding = 1 },
        },
        preset = {
            keys = {
                { icon = " ", key = "f", desc = "Find files", action = ":Telescope find_files" },
                { icon = " ", key = "g", desc = "Find text", action = ":Telescope live_grep" },
                { icon = " ", key = "n", desc = "New file", action = ":enew | startinsert" },
                { icon = " ", key = "c", desc = "Config", action = function()
                    require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
                end },
                { icon = " ", key = "q", desc = "Quit", action = ":qa" },
            },
        },
    },
})
