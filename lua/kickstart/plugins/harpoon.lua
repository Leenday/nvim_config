-- Harpoon2 is a Neovim plugin for better navigation between set of files
-- https://github.com/ThePrimeagen/harpoon

local plugins = {
  'https://github.com/nvim-lua/plenary.nvim',
  { src = 'https://github.com/ThePrimeagen/harpoon', version = 'harpoon2'},
}

vim.pack.add(plugins)

local harpoon = require('harpoon')

harpoon:setup()

vim.keymap.set("n", "<leader>hm", function() harpoon:list():add() end, { desc = 'Add current file to the list' })
vim.keymap.set("n", "<leader>ha", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'Show all added files' })
