-- Native LSP and completion: no completion engine or snippet dependencies.
vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index', '--clang-tidy' },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
  root_markers = { '.clangd', 'compile_commands.json', 'compile_flags.txt', '.git' },
})
vim.lsp.config('rust_analyzer', {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', 'rust-project.json', '.git' },
  settings = { ['rust-analyzer'] = { check = { command = 'clippy' } } },
})
for name, executable in pairs({ clangd = 'clangd', rust_analyzer = 'rust-analyzer' }) do
  if vim.fn.executable(executable) == 1 then
    vim.lsp.enable(name)
  end
end
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = event.buf, desc = desc })
    end
    map('gd', vim.lsp.buf.definition, 'Definition')
    map('grr', function()
      vim.lsp.buf.references(nil, { on_list = function(result)
        vim.fn.setqflist({}, ' ', result)
        if #result.items > 0 then vim.cmd.cfirst() end
      end })
    end, 'References (navigate with :cnext / :cprev)')
    map('K', vim.lsp.buf.hover, 'Hover')
    map('<leader>rn', vim.lsp.buf.rename, 'Rename')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
    map('<leader>f', function() vim.lsp.buf.format({ async = true }) end, 'Format')
  end,
})
vim.keymap.set('i', '<C-Space>', vim.lsp.completion.get, { desc = 'Complete' })
vim.keymap.set('i', '<Tab>', function()
  return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
end, { expr = true })
vim.keymap.set('i', '<S-Tab>', function()
  return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
end, { expr = true })
vim.keymap.set('i', '<CR>', function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info().selected >= 0 then
    return vim.api.nvim_replace_termcodes('<C-y>', true, false, true)
  end
  local ok, autopairs = pcall(require, 'nvim-autopairs')
  local newline = ok and autopairs.autopairs_cr()
    or vim.api.nvim_replace_termcodes('<CR>', true, false, true)
  if vim.fn.pumvisible() == 1 then
    newline = vim.api.nvim_replace_termcodes('<C-e>', true, false, true) .. newline
  end
  return newline
end, { expr = true, replace_keycodes = false, desc = 'Accept completion or expand pairs' })
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '󰌵',
    },
  },
})
