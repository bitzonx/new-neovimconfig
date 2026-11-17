-- Run Yazi in the current window and use its chooser file to open selections.
-- This avoids a terminal split and needs no Neovim file-manager dependencies.
vim.api.nvim_create_user_command('Yazi', function()
  if vim.fn.executable('yazi') ~= 1 then
    vim.notify('Install yazi and restart Neovim to use the file manager.', vim.log.levels.WARN)
    return
  end
  local previous = vim.api.nvim_get_current_buf()
  local path = vim.api.nvim_buf_get_name(previous)
  if path == '' then path = vim.fn.getcwd() end
  local chooser = vim.fn.tempname()
  local win = vim.api.nvim_get_current_win()
  local terminal = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_win_set_buf(win, terminal)
  vim.bo[terminal].bufhidden = 'wipe'
  vim.fn.jobstart({ 'yazi', path, '--chooser-file', chooser }, {
    term = true,
    on_exit = function(_, code)
      vim.schedule(function()
        local files = vim.fn.filereadable(chooser) == 1 and vim.fn.readfile(chooser) or {}
        vim.fn.delete(chooser)
        if vim.api.nvim_win_is_valid(win) then
          if vim.api.nvim_buf_is_valid(previous) then vim.api.nvim_win_set_buf(win, previous) end
          if code == 0 then
            for index, file in ipairs(files) do
              if index == 1 then
                vim.api.nvim_win_call(win, function() vim.cmd.edit(vim.fn.fnameescape(file)) end)
              else
                vim.fn.bufadd(file)
              end
            end
          end
        end
        if vim.api.nvim_buf_is_valid(terminal) then vim.api.nvim_buf_delete(terminal, { force = true }) end
      end)
    end,
  })
  vim.cmd.startinsert()
end, { desc = 'Yazi in the current window' })
