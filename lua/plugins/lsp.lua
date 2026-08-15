-- In your plugins.lua (or equivalent)
return {
    'neovim/nvim-lspconfig',
    config = function()
        vim.opt.signcolumn = 'yes'

        -- Set default capabilities (no need to manually extend)
        -- cmp_nvim_lsp will handle this automatically when using vim.lsp.config()

        vim.api.nvim_create_autocmd('LspAttach', {
            desc = 'LSP actions',
            callback = function(event)
                local opts = { buffer = event.buf }
                -- Your keymaps here (unchanged)
                vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
                vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
                vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
                vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
                vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
                vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
                vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
                vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
                vim.keymap.set({'n', 'x'}, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
                vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
            end,
        })

        -- LSP Servers (no need to call enable() if using lazy loading via event/filetype)
        vim.lsp.config('lua_ls', {})
        vim.lsp.enable('lua_ls')
        vim.lsp.config('clojure_lsp', {})
        vim.lsp.enable('clojure_lsp')
        vim.lsp.config('cobol_ls', {})
        vim.lsp.enable('cobol_ls')
        vim.lsp.config('bashls', {})
        vim.lsp.enable('bashls')
        vim.lsp.config('fennel_ls', {})
        vim.lsp.enable('fennel_ls')
--        vim.lsp.config('html', {})
--        vim.lsp.enable('html')
        vim.lsp.config('powershell_es', {})
        vim.lsp.enable('powershell_es')
        vim.lsp.config('pylsp', {})
        vim.lsp.enable('pylsp')
        vim.lsp.config('racket_langserver', {})
        vim.lsp.enable('racket_langserver')
        vim.lsp.config('cssmodules_ls', {})
        vim.lsp.enable('cssmodules_ls')
        vim.lsp.config('ts_ls', {})
        vim.lsp.enable('ts_ls')
        -- Add others as needed
    end,
}
