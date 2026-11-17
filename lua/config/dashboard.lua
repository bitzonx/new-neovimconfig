local function highlights()
  local set = vim.api.nvim_set_hl
  set(0, 'DashboardHeader', { fg = '#7dcfff', bold = true })
  set(0, 'DashboardIcon', { fg = '#bb9af7' })
  set(0, 'DashboardDesc', { fg = '#c0caf5' })
  set(0, 'DashboardKey', { fg = '#9ece6a', bold = true })
  set(0, 'DashboardFooter', { fg = '#7f8caa', italic = true })
end
highlights()
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('DashboardPalette', { clear = true }),
  callback = highlights,
})

local function recent_files()
  local files = vim.tbl_filter(function(path)
    return vim.fn.filereadable(path) == 1
  end, vim.v.oldfiles)
  if #files == 0 then
    vim.notify('No recent files yet. Open something with Yazi.', vim.log.levels.INFO)
    return
  end
  vim.ui.select(files, {
    prompt = 'Recent files',
    format_item = function(path) return vim.fn.fnamemodify(path, ':~:.') end,
  }, function(path)
    if path then vim.cmd.edit(vim.fn.fnameescape(path)) end
  end)
end

return {
  theme = 'doom',
  hide = { statusline = true, tabline = true, winbar = true },
  config = {
    vertical_center = true,
    header = {
      '',
      '███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗',
      '████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║',
      '██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║',
      '██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║',
      '██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║',
      '╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝',
      '',
      '───────────────────  C / C++ / RUST  ───────────────────',
      '',
      '',
    },
    center = {
      { icon = '    ', desc = 'Explore files       ', key = 'e', action = 'Yazi' },
      { icon = '    ', desc = 'New buffer          ', key = 'n', action = 'enew' },
      { icon = '    ', desc = 'Recent files        ', key = 'r', action = recent_files },
      { icon = '    ', desc = 'Configuration       ', key = 'c', action = function()
        vim.cmd.edit(vim.fn.stdpath('config') .. '/init.lua')
      end },
      { icon = '    ', desc = 'Plugins             ', key = 'p', action = 'Lazy' },
      { icon = '    ', desc = 'Quit                ', key = 'q', action = 'confirm quit' },
    },
    footer = {
      '',
      '───────────────────────────────────────────────────────',
      '',
      'SPACE e  files     SHIFT h / l  buffers     SPACE w  save',
      '',
      'One window. Full focus.',
    },
  },
}
