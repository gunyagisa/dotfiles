for _, key in ipairs({ 'h', 'j', 'k', 'l' }) do
  vim.keymap.set('n', '<leader>w' .. key, '<C-w>' .. key)
end
