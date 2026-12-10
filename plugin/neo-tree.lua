-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
})

require('neo-tree').setup({
    filesystem = {
      follow_current_file = {
        enabled = true,
        leave_dirs_open = false,
      },
      window = {
        mappings = {
          ['\\'] = 'close_window',
        },
      },
    }
})

vim.keymap.set('n', '\\', ':Neotree reveal<CR>', {desc = 'NeoTree reveal'})

-- open nvim tree if I pass in 0 args
vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    if vim.fn.argc(-1) == 0 then
      vim.cmd("Neotree reveal")
    end
  end
})

