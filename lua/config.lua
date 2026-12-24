local function set_theme()
    if vim.o.background == "light" then
        vim.cmd.colorscheme("github_light")
    else
        vim.cmd.colorscheme("github_dark_dimmed")
    end
end
set_theme()

vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = set_theme,
})

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.smarttab = true
vim.opt.softtabstop = 4
-- Default
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Per-language indentation
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "python" },
    callback = function()
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.softtabstop = 4
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "cpp", "c", "objc", "objcpp" },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
    end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gy', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  end,
})


local function jump_to_definition(opts)
  opts = opts or {}
  local client = vim.lsp.get_clients({ bufnr = 0, method = 'textDocument/definition' })[1]
  if not client then
    vim.notify('No LSP client attached', vim.log.levels.WARN)
    return
  end

  local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
  vim.lsp.buf_request(0, 'textDocument/definition', params, function(err, result)
    if err or not result or vim.tbl_isempty(result) then
      vim.notify('No definitions found', vim.log.levels.WARN)
      return
    end
    local loc = result[1]
    local uri = type(loc) == 'table' and (loc.uri or loc.targetUri)
    if not uri then
      vim.lsp.buf.definition()
      return
    end
    if opts.new_tab then
      vim.cmd('tab split')
    end
    vim.lsp.util.show_document(loc, client.offset_encoding, { focus = true })
    vim.cmd('normal! zt')
  end)
end

vim.keymap.set('n', 'gd', function() jump_to_definition() end,
  { desc = 'LSP: definition' })

vim.keymap.set('n', '<leader>gd', function() jump_to_definition({ new_tab = true }) end,
  { desc = 'LSP: definition in new tab' })

vim.keymap.set('n', 'gr', function()
  require('telescope.builtin').lsp_references()
end, opts)

vim.keymap.set('n', 'gpd', function()
  require('telescope.builtin').lsp_definitions({ jump_type = 'never' })
end, opts)


vim.opt.clipboard = "unnamedplus"

if vim.g.neovide then

    vim.o.guifont = "JetBrainsMono\\ Nerd\\ Font:h13"

    vim.g.neovide_padding_top = 10

    vim.g.neovide_padding_bottom = 10

    vim.g.neovide_padding_left = 14

    vim.g.neovide_padding_right = 14

    vim.g.neovide_cursor_animation_length = 0.08

    vim.g.neovide_cursor_trail_size = 0.2

end
