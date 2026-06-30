vim.keymap.set('n', '-', '<cmd>Oil<CR>')
vim.keymap.set('n', ';', ':', { noremap = true, silent = true, desc = 'command mode' })
vim.keymap.set('n', '<leader>tp', '<cmd>TypstPreview<CR>')
vim.keymap.set('i', '<C-s>', '<cmd>w<CR>')
-- quickfix
vim.keymap.set('n', '<leader>tt', "<cmd>cgetexpr system('snitch')<CR><cmd>copen<CR>", { noremap = true, silent = true, desc = 'Find Todo' })
vim.keymap.set('n', '<leader>j', '<cmd>cn<CR>', { noremap = true, silent = true, desc = 'QuickFix next' })
vim.keymap.set('n', '<leader>k', '<cmd>cp<CR>', { noremap = true, silent = true, desc = 'QuickFix previous' })
vim.keymap.set('n', '<leader>o', function()
  local qf_winid = vim.fn.getqflist({ winid = 0 }).winid
  local action = qf_winid > 0 and 'cclose' or 'copen'
  vim.cmd('botright ' .. action)
end, { noremap = true, silent = true, desc = 'QuickFix open' })


local function snap_to_line()
  -- Get the current cursor position
  local col = vim.fn.col '.'
  local line = vim.fn.line '.'

  -- Check if the cursor is in a virtual cell
  if col == vim.fn.col '$' then
    -- Move to the nearest line if in a virtual cell
    vim.defer_fn(function()
      vim.api.nvim_win_set_cursor(0, { line, col - 1 })
    end, 0)
  end
end

-- Create an autocommand group for snapping to line
vim.api.nvim_create_augroup('SnapToLineGroup', { clear = true })

-- Autocommand to call snap_to_line when entering insert mode
vim.api.nvim_create_autocmd('InsertEnter', {
  group = 'SnapToLineGroup',
  callback = snap_to_line,
})


