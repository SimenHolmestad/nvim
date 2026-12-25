-- Se https://neovide.dev/configuration.html for mer konfigurasjon
if vim.g.neovide then
  -- Simple fullscreen draws over the notch, so pad the top while fullscreen
  local notch_padding = 66
  vim.g.neovide_macos_simple_fullscreen = true
  vim.g.neovide_padding_top = notch_padding
  vim.g.neovide_cursor_animation_length = 0
  vim.g.neovide_scroll_animation_length = 0.2
  vim.g.neovide_hide_mouse_when_typing = true

  vim.keymap.set('n', '<D-C-Ø>', function()
    vim.g.neovide_macos_simple_fullscreen = not vim.g.neovide_macos_simple_fullscreen
    vim.g.neovide_padding_top = vim.g.neovide_macos_simple_fullscreen and notch_padding or 0
  end, { noremap = true, desc = 'Toggle fullscreen' })

  -- Change font size with Ctrl + Plus/Minus/0
  vim.g.neovide_scale_factor = 1.0
  local change_scale_factor = function(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set({ 'n', 'i' }, '<C-+>', function()
    change_scale_factor(1.10)
  end, { desc = 'Increase font size' })
  vim.keymap.set({ 'n', 'i' }, '<C-->', function()
    change_scale_factor(1 / 1.10)
  end, { desc = 'Decrease font size' })
  vim.keymap.set({ 'n', 'i' }, '<C-0>', function()
    vim.g.neovide_scale_factor = 1.0
  end, { desc = 'Reset scale to default' })
end
