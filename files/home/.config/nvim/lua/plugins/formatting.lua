return {
    {
        "stevearc/conform.nvim",
        opts = {
            notify_on_error = true,
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "ruff_format" },
            },
            format_on_save = {
                timeout_ms = 3000,
                lsp_format = "fallback",
            },
        },
        config = function(_, opts)
            require("conform").setup(opts)

            vim.keymap.set("n", "<leader>f", function()
                require("conform").format({
                    async = true,
                    lsp_format = "fallback",
                })
            end, { desc = "Format current buffer" })
        end,
    },
}
