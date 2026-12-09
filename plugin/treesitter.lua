-- Treesitter
-- parser-generator/syntax-tree library, for folding, highlighting

-- https://tree-sitter.github.io/tree-sitter/
-- https://neovim.io/doc/user/treesitter/

vim.api.nvim_create_autocmd('PackChanged', { callback = function(ev)
  local name, kind = ev.data.spec.name, ev.data.kind
  if name == 'nvim-treesitter' and kind == 'update' then
    if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
    vim.cmd('TSUpdate')
  end
end })

vim.pack.add({ 'https://github.com/nvim-treesitter/nvim-treesitter' })

local parsers = {
  'bash',
  'diff',
  'dockerfile',
  'git_config',
  'git_rebase',
  'gitattributes',
  'gitcommit',
  'gitignore',
  'go',
  'gomod',
  'gosum',
  'html',
  'json',
  'toml',
  'yaml',
  'lua',
  'luadoc',
  'make',
  'markdown',
  'markdown_inline',
  'python',
  'terraform',
  'vim',
  'vimdoc',
}

require('nvim-treesitter').install(parsers)

-- Apparently vim filetypes don't always line up with the tree-sitter parser names
-- So the patterns need to be registered more cleverly
-- pulled from https://mhpark.me/posts/update-treesitter-main/
local patterns = {}
for _, parser in ipairs(parsers) do
  local parser_patterns = vim.treesitter.language.get_filetypes(parser)
  for _, pp in pairs(parser_patterns) do
    table.insert(patterns, pp)
  end
end

-- turn on treesitter highlighting
vim.api.nvim_create_autocmd('FileType', {
  pattern = patterns,
  callback = function()
    vim.treesitter.start()
  end,
})

