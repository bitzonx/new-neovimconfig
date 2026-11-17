-- Keep one ordinary window per tab. Floating LSP/help/plugin popups are allowed.
vim.api.nvim_create_autocmd('WinNew', {
  callback = function()
    local win = vim.api.nvim_get_current_win()
    vim.schedule(function()
      if not vim.api.nvim_win_is_valid(win) or vim.api.nvim_win_get_config(win).relative ~= '' then return end
      local tab = vim.api.nvim_win_get_tabpage(win)
      for _, other in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
        if other ~= win and vim.api.nvim_win_get_config(other).relative == '' then
          local buf = vim.api.nvim_win_get_buf(win)
          local ok = pcall(vim.api.nvim_win_close, win, false)
          if ok and vim.api.nvim_buf_is_valid(buf) then vim.api.nvim_win_set_buf(other, buf) end
          return
        end
      end
    end)
  end,
})
for _, key in ipairs({ 's', 'v', '<C-s>', '<C-v>', 'n', '<C-n>', 'f', '<C-f>', '}', ']' }) do
  vim.keymap.set('n', '<C-w>' .. key, '<Nop>', { desc = 'Splits disabled' })
end
vim.keymap.set('n', '<C-w>d', vim.lsp.buf.definition, { desc = 'Definition in current window' })
