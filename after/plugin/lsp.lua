local lsp_zero = require('lsp-zero')

vim.lsp.enable('eslint')

lsp_zero.on_attach(function(client, bufnr)
    local opts = { buffer = bufnr, remap = false }

    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
    vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
    vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
    vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = 1 }) end, opts)
    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = -1 }) end, opts)
    vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
    vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
    vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
    vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
end)

require('mason').setup({})

local ok, registry = pcall(require, 'mason-registry')
-- Only hit the network to refresh the registry when tree-sitter-cli is missing,
-- instead of refreshing on every startup.
if ok and not registry.is_installed('tree-sitter-cli') then
    registry.refresh(function()
        registry.get_package('tree-sitter-cli'):install()
    end)
end

require('mason-lspconfig').setup({
    ensure_installed = { 'rust_analyzer' },
    handlers = {
        lsp_zero.default_setup,
        lua_ls = function()
            local lua_opts = lsp_zero.nvim_lua_ls()
            vim.lsp.config('lua_ls', lua_opts)
            vim.lsp.enable('lua_ls')
        end,
    }
})
-- mason-nvim-dap is configured in lua/ragingpenguin/plugins.lua

--local cmp = require('cmp')
--local cmp_select = { behavior = cmp.SelectBehavior.Select }
--
--cmp.setup({
--  sources = {
--    { name = 'path' },
--    { name = 'nvim_lsp' },
--    { name = 'nvim_lua' },
--  },
--  formatting = lsp_zero.cmp_format(),
--  mapping = cmp.mapping.preset.insert({
--    ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
--    ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
--    ['<C-y>'] = cmp.mapping.confirm({ select = true }),
--    ['<C-Space>'] = cmp.mapping.complete(),
--  }),
--})
