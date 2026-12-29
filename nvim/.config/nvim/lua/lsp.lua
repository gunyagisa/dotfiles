if vim.fn.executable('clangd') == 1 then
  vim.lsp.config('clangd', {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
    root_markers = { '.clangd', 'compile_commands.json', '.git' },
  })
  vim.lsp.enable('clangd')
end

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local buf = vim.lsp.buf
    for key, action in pairs({
      d = buf.definition, r = buf.rename, f = buf.format,
      t = buf.type_definition, x = buf.references, a = buf.code_action,
      h = buf.hover, s = buf.document_symbol,
    }) do
      vim.keymap.set('n', '<leader>l' .. key, action, { buffer = event.buf })
    end
  end,
})
