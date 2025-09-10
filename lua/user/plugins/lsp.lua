require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { "pylsp", "clangd", "lua_ls" },
}

local capabilities = require('cmp_nvim_lsp').default_capabilities()
local lspconfig = require('lspconfig')

lspconfig.clangd.setup {
    capabilities = capabilities
}
-- 필요에 따라 다른 LSP 서버 설정도 추가합니다.
-- lspconfig.pylsp.setup({ capabilities = capabilities })
-- lspconfig.lua_ls.setup({ capabilities = capabilities })
-- lspconfig.bashls.setup({ capabilities = capabilities })
