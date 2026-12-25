-- LSP configuration name, Mason package and executable to look for.
return {
    { name = "pyright", package = "pyright", executable = "pyright-langserver" },
    { name = "clangd", package = "clangd", executable = "clangd" },
    { name = "yamlls", package = "yaml-language-server", executable = "yaml-language-server" },
    { name = "jsonls", package = "json-lsp", executable = "vscode-json-language-server" },
    { name = "texlab", package = "texlab", executable = "texlab" },
    { name = "lua_ls", package = "lua-language-server", executable = "lua-language-server" },
}
