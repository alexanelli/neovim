-- LSP Plugins

vim.pack.add({
  'https://github.com/neovim/nvim-lspconfig'
})

vim.lsp.enable('gopls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('terraformls')
vim.lsp.enable('pyright')
vim.lsp.enable('yamlls')
vim.lsp.enable('lua_ls')
vim.lsp.enable('helm_ls')

--[[

brew install gopls rust-analyzer pyright yaml-language-server lua-language-server helm-ls

brew install hashicorp/tap/terraform-ls

--]]
