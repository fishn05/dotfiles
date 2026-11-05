vim.lsp.enable({ 'bashls', 'clangd', 'cssls', 'eslint', 'html', 'gopls', 'jsonls', 'lua_ls', 'pyright', 'ruff', 'tailwindcss', 'ts_ls', 'yamlls' })

vim.lsp.config('clangd', {
    cmd = {
        "clangd",
        "--background-index",
        "--cross-file-rename",
        "--fallback-style=webkit",
        "--log=verbose",
    },
})
