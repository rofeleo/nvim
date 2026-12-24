local severity = vim.diagnostic.severity

vim.diagnostic.config({
    virtual_text = {
        severity = { min = severity.WARN },
        spacing = 2,
        prefix = "●",
    },
    signs = {
        severity = { min = severity.WARN },
    },
    update_in_insert = true,
})

local group = vim.api.nvim_create_augroup("UserLsp", { clear = true })

local function definition_in_tab(buf)
    local client = vim.lsp.get_clients({
        bufnr = buf,
        method = "textDocument/definition",
    })[1]
    if not client then
        vim.notify("No LSP client supports definitions", vim.log.levels.WARN)
        return
    end

    local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
    client:request("textDocument/definition", params, function(err, result)
        if err or not result or vim.tbl_isempty(result) then
            vim.notify("No definitions found", vim.log.levels.WARN)
            return
        end
        local location = (result.uri or result.targetUri) and result or result[1]
        if not location or vim.api.nvim_get_current_buf() ~= buf then
            return
        end
        vim.cmd("tab split")
        vim.lsp.util.show_document(location, client.offset_encoding, { focus = true })
        vim.cmd("normal! zt")
    end, buf)
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(args)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "LSP: definition")
        map("gD", vim.lsp.buf.declaration, "LSP: declaration")
        map("gy", vim.lsp.buf.type_definition, "LSP: type definition")
        map("K", vim.lsp.buf.hover, "LSP: hover")
        map("<leader>gd", function()
            definition_in_tab(args.buf)
        end, "LSP: definition in new tab")
        map("gr", function()
            require("telescope.builtin").lsp_references()
        end, "LSP: references")
        map("gpd", function()
            require("telescope.builtin").lsp_definitions({ jump_type = "never" })
        end, "LSP: list definitions")
        map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
    end,
})

for _, server in ipairs({ "pyright", "clangd", "yamlls", "jsonls", "texlab", "lua_ls" }) do
    vim.lsp.enable(server)
end
