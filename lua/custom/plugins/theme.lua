  vim.pack.add { 'https://github.com/rebelot/kanagawa.nvim' }
  require('kanagawa').setup {}
  vim.cmd.colorscheme 'kanagawa'

  vim.cmd [[
    highlight Normal guibg=none
    highlight NonText guibg=none
    highlight Normal ctermbg=none
    highlight NonText ctermbg=none
  ]]
