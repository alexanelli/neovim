--[[

    You can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

  run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something.

    There's a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

If you experience any errors while trying to install, run `:checkhealth` for more info.

--]]

-- ####################
--- Leader
-- ####################

-- Using comma as the leader key
-- I chose comma because you usually hit space after a comma, which leaves every other key free to be assigned with no weirdness
-- considered using space, but it adds delay for some people?
-- If you use space, make sure you have no other semi-conflicting bindings causing lag by searching via `verbose imap <space>`
-- `g` is also another decent consideration (as vim already has mappings that start with `g` so it feels conventional)

-- See `:help mapleader`

-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ','
vim.g.maplocalleader = ','

-- ,cp - Set for COPY mode (turn off non-printing chars)
-- getting rid of these for now as they seem to maybe intersect with some of the kickstart stuff
-- vim.api.nvim_set_keymap('n', '<Leader>cp', ':set nonumber<CR>:set nolist<CR>', {})
-- ,pc - Opposite of ,cp - turns on non-printing chars
-- vim.api.nvim_set_keymap('n', '<Leader>pc', ':set number<CR>:set list<CR>', {})

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true


-- ##################### NEW STUFF #############################

-- plugins are all installed via the /plugin directory
-- neovim discovers and executes them (in alphabetical order) automatically during startup.

vim.api.nvim_create_autocmd('PackChanged', { callback = function(ev)
  local name, kind = ev.data.spec.name, ev.data.kind
  if name == 'nvim-treesitter' and kind == 'update' then
    if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
    vim.cmd('TSUpdate')
  end
end })

--- Because most plugins are hosted on GitHub, you can use the helper
--- function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

-- plugin pre-reqs
vim.pack.add({
  -- telescope
  gh 'nvim-lua/plenary.nvim',
  gh 'nvim-telescope/telescope-fzf-native.nvim',
  gh 'nvim-telescope/telescope-ui-select.nvim',
  gh 'nvim-tree/nvim-web-devicons', -- optional, requires Nerd Font

  -- neotree
  -- "https://github.com/nvim-lua/plenary.nvim",
  -- "https://github.com/nvim-tree/nvim-web-devicons", -- optional, requires Nerd Font
  gh 'MunifTanjim/nui.nvim',

  -- lualine
  -- "https://github.com/nvim-web-devicons"

  -- nvim-autopairs
  gh 'hrsh7th/nvim-cmp',

  -- folke/todo-comments
  -- nvim-lua/plenary.nvim

})

-- config lite plugins
vim.pack.add({
  gh 'tpope/vim-sleuth', -- auto detect tabstop and shiftwidth
  gh 'nvim-treesitter/nvim-treesitter-context',
  gh 'nvim-lualine/lualine.nvim',
  gh 'folke/tokyonight.nvim',
  gh 'folke/todo-comments.nvim',
  gh 'wallpants/github-preview.nvim' --render mardown in browser ("github flavor")
})

vim.cmd.colorscheme 'tokyonight-night' -- you can further configure highlights via vim.cmd.hi

-- folke/todo-comments.nvim
vim.keymap.set('n', '<leader>st', '<cmd>TodoTelescope<cr>', { desc = '[S]earch [t]odo'})
-- wallpants/github-preview.nvim
vim.keymap.set('n', '<leader>tg', '<cmd>GithubPreviewToggle<cr>', { desc = '[t]oggle [g]ithub markdown renderer' })

-- old plugins no longer used; for posterity?
-- oil.nvim, better file explorer
-- folke/lazydev.nvim -- lua lsp for neovim specific config/runtime/plugins/apis

-- ##################### END NEW STUFF #############################

require 'options'
require 'keymaps'

-- ####################
-- TODO
-- ####################

-- for lazy loading see:
-- https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack#lazy-loading


-- render markdown in vim buffer
-- this thing is being weird for whatever reason so I'm turning it off for now
-- {
--   'MeanderingProgrammer/render-markdown.nvim',
--   dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
--   -- only load this plugin when I open a markdown file
--   -- TODO: maybe try using `ft = {markdown}` instead for a less hacky version?
--   -- turnin this off for now, I can always toggle it on manually?
--   event = {'BufRead *.md'},
--   keys = {
--     { '<leader>tm', '<cmd>RenderMarkdown buf_toggle<cr>', desc = '[t]oggle [m]arkdown renderer' }
--   },
--   config = function ()
--     require('render-markdown').setup({
--       anti_conceal = { enabled = false },
--     })
--   end
-- },

-- maybe try relative line numbers for better jumping?
-- I don't really do jumping rn so it'd be a habit change
-- vim.opt.relativenumber = true

-- Sync clipboard between OS and Neovim.
-- this is on in kickstart, not sure if worth revisiting but last time I tried this I remember it being annoying
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
-- vim.schedule(function()
--   vim.opt.clipboard = 'unnamedplus'
-- end)

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

-- look into "copyindent" (vim option)
