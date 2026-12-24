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

require("bufferline").setup({
    options = {
        mode = "tabs",
        diagnostics = "nvim_lsp",
        always_show_bufferline = false,
    },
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
