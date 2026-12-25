require("mason").setup()

local missing = {}
for _, server in ipairs(require("lsp_servers")) do
    if vim.fn.executable(server.executable) ~= 1 then
        table.insert(missing, server)
    end
end

if #missing == 0 then
    return
end

local registry = require("mason-registry")
registry.refresh(function(success)
    if not success then
        vim.schedule(function()
            vim.notify("Mason registry refresh failed", vim.log.levels.WARN)
        end)
        return
    end

    for _, server in ipairs(missing) do
        if registry.has_package(server.package) then
            local package = registry.get_package(server.package)
            if not package:is_installed() and not package:is_installing() then
                package:install({}, function(installed)
                    vim.schedule(function()
                        if installed then
                            if vim.lsp.is_enabled(server.name) then
                                vim.lsp.enable(server.name)
                            end
                        else
                            vim.notify("Mason failed to install " .. server.package, vim.log.levels.WARN)
                        end
                    end)
                end)
            end
        else
            vim.schedule(function()
                vim.notify("Unknown Mason package: " .. server.package, vim.log.levels.WARN)
            end)
        end
    end
end)
