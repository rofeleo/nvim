vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>", { desc = "Outline" })
vim.keymap.set("n", "<leader>e", "<Cmd>Explore<CR>", { desc = "Explore files" })

-- Save
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })

-- Quit
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })

-- Clear search highlight
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window below" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window above" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Diagnostics" })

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

vim.keymap.set("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "]b", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })

vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle line comment" })
vim.keymap.set("x", "<leader>/", "gc", { remap = true, desc = "Toggle selection comment" })
