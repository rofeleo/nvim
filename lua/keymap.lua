vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>")
vim.keymap.set("n", "<leader>e", "<Cmd>Explore<CR>")

-- Save
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>")

-- Quit
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>")

-- Clear search highlight
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)


-- VimTeX
vim.keymap.set("n", "<leader>tt", "<cmd>VimtexCompile<CR>", {
    desc = "TeX: compile",
})

vim.keymap.set("n", "<leader>tv", "<cmd>VimtexView<CR>", {
    desc = "TeX: view PDF",
})

vim.keymap.set("n", "<leader>te", "<cmd>VimtexErrors<CR>", {
    desc = "TeX: errors",
})

vim.keymap.set("n", "<leader>tk", "<cmd>VimtexStop<CR>", {
    desc = "TeX: stop compilation",
})

vim.keymap.set("n", "<leader>to", "<cmd>VimtexTocOpen<CR>", {
    desc = "TeX: table of contents",
})

local builtin = require('telescope.builtin')
-- Telescope
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })

vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "LSP code action" })
