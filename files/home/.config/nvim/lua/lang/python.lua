local M = {}

function M.setup(capabilities)
    vim.lsp.config("basedpyright", {
        capabilities = capabilities,
        settings = {
            basedpyright = {
                analysis = {
                    autoImportCompletions = true,
                    autoSearchPaths = true,
                    diagnosticMode = "openFilesOnly",
                    typeCheckingMode = "basic",
                    useLibraryCodeForTypes = true,
                },
            },
        },
    })

    vim.lsp.config("ruff", {
        capabilities = capabilities,
        init_options = {
            settings = {
                organizeImports = true,
            },
        },
        on_attach = function(client)
            client.server_capabilities.hoverProvider = false
        end,
    })

    vim.lsp.enable("basedpyright")
    vim.lsp.enable("ruff")
end

return M
