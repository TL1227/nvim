return {
    {
        'neovim/nvim-lspconfig',
        config = function()
            --C++
            --[[

            require("lspconfig").omnisharp.setup {
                cmd = { "omnisharp.cmd" },
                settings = {
                    FormattingOptions = {
                        EnableEditorConfigSupport = true
                    },
                    Sdk = {
                        IncludePrereleases = true
                    },
                },
            }
            ]]--

            vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim" }, }, }, } })

            vim.lsp.enable('clangd')
            vim.lsp.enable('lua_ls')
            --vim.lsp.enable('pylsp')
            vim.lsp.enable('pyright')

            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
            })
        end
    },
    {
        'williamboman/mason.nvim',
        config = function()
            require("mason").setup()
        end,
    },
}

