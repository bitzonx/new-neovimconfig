vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = 'yes'
vim.opt.fillchars:append({ eob = ' ' })
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.undofile = true
vim.opt.hidden = true
-- Share normal yank, delete, and paste operations with the system clipboard.
vim.opt.clipboard = 'unnamedplus'
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.cmd.colorscheme('midnight')
require('config.transparency')

require('config.single-window')
require('config.yazi')
require('config.lsp')

local map = vim.keymap.set
map('n', '<leader>w', '<cmd>write<cr>', { desc = 'Save' })
map('n', '<leader>q', '<cmd>confirm quit<cr>', { desc = 'Quit' })
map('n', '<S-l>', '<cmd>bnext<cr>', { desc = 'Next buffer' })
map('n', '<S-h>', '<cmd>bprevious<cr>', { desc = 'Previous buffer' })
map('n', '<leader>bd', '<cmd>bdelete<cr>', { desc = 'Close buffer' })
map('n', '<leader>e', '<cmd>Yazi<cr>', { desc = 'Yazi' })
map('n', '<leader>h', '<cmd>Dashboard<cr>', { desc = 'Dashboard' })

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath })
  if vim.v.shell_error ~= 0 then
    vim.notify('Cannot install lazy.nvim: ' .. output, vim.log.levels.ERROR)
    return
  end
end
vim.opt.rtp:prepend(lazypath)
require('lazy').setup({
  {
    'nvim-tree/nvim-web-devicons',
    lazy = false,
    opts = { default = true },
  },
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 1000,
    opts = {
      style = 'storm',
      transparent = true,
      styles = { sidebars = 'transparent', floats = 'transparent' },
    },
    config = function(_, opts)
      require('tokyonight').setup(opts)
      vim.cmd.colorscheme('tokyonight-storm')
    end,
  },
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {
      presets = { command_palette = true, bottom_search = true, long_message_to_split = false },
      views = {
        cmdline_popup = { border = { style = 'rounded' } },
        popupmenu = { border = { style = 'rounded' } },
        -- Message history must also respect the no-splits preference.
        messages = { backend = 'popup', enter = true },
      },
      commands = {
        history = { view = 'popup' },
        all = { view = 'popup' },
      },
      lsp = { hover = { enabled = false }, signature = { enabled = false } },
    },
  },
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    -- Keep Enter owned by the native completion mapping.
    opts = { map_cr = false },
  },
  {
    'rachartier/tiny-glimmer.nvim',
    event = 'VeryLazy',
    opts = {},
  },
  {
    'nvimdev/dashboard-nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = function() return require('config.dashboard') end,
  },
}, { checker = { enabled = false }, change_detection = { notify = false } })
