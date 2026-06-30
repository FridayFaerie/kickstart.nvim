local function gh(repo) return 'https://github.com/' .. repo end
local map = function(lhs, modes, rhs, desc)
  vim.keymap.set(modes, lhs, rhs, { desc = desc })
end

vim.pack.add { gh 'stevearc/oil.nvim' }
require('oil').setup {}

vim.pack.add { gh 'folke/flash.nvim' }
local flash = require('flash')
flash.setup {}
map("s", { "n", "x", "o" }, function() flash.jump() end, "Flash")
map("S", { "n", "x", "o" }, function() flash.treesitter() end, "Flash Treesitter")
map("r", { "o" }, function() flash.remote() end, "Remote Flash")
map("R", { "o", "x" }, function() flash.treesitter_search() end, "Treesitter Search")
map("<c-s>", { "c" }, function() flash.toggle() end, "Toggle Flash Search")
