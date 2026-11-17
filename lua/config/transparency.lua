local function transparent_backgrounds()
  for _, group in ipairs({
    'Normal', 'NormalNC', 'NormalFloat', 'FloatBorder',
    'SignColumn', 'EndOfBuffer', 'LineNr', 'CursorLineNr',
    'FoldColumn', 'WinSeparator', 'MsgArea',
    'NoiceCmdlinePopup', 'NoiceCmdlinePopupBorder',
    'NoicePopupmenu', 'NoicePopupmenuBorder',
  }) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end
end

local group = vim.api.nvim_create_augroup('TransparentBackgrounds', { clear = true })
vim.api.nvim_create_autocmd({ 'ColorScheme', 'VimEnter' }, {
  group = group,
  callback = function() vim.schedule(transparent_backgrounds) end,
})
vim.api.nvim_create_autocmd('User', {
  group = group,
  pattern = 'LazyLoad',
  callback = function() vim.schedule(transparent_backgrounds) end,
})
transparent_backgrounds()
