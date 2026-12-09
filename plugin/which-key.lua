vim.pack.add({ 'https://github.com/folke/which-key.nvim' })

require('which-key').setup()

-- Document existing key chains
require('which-key').add {
  { '<leader>c', group = '[C]ode' },
  { '<leader>d', group = '[D]ocument' },
  { '<leader>i', group = '[i]nsert' },
  { '<leader>r', group = '[R]ename' },
  { '<leader>s', group = '[s]earch' },
  { '<leader>w', group = '[W]orkspace' },
  { '<leader>t', group = '[T]oggle' },
  { '<leader>g', group = '[G]it Hunk', mode = { 'n', 'v' } },
}
