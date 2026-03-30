-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps heroe
-- Disable arrow keys in all modes
local opts = { noremap = true, silent = true }

vim.keymap.set("n", "<Left>", "<NOP>", opts)
vim.keymap.set("n", "<Right>", "<NOP>", opts)
vim.keymap.set("n", "<Up>", "<NOP>", opts)
vim.keymap.set("n", "<Down>", "<NOP>", opts)

vim.keymap.set("i", "<Left>", "<NOP>", opts)
vim.keymap.set("i", "<Right>", "<NOP>", opts)
vim.keymap.set("i", "<Up>", "<NOP>", opts)
vim.keymap.set("i", "<Down>", "<NOP>", opts)

vim.keymap.set("v", "<Left>", "<NOP>", opts)
vim.keymap.set("v", "<Right>", "<NOP>", opts)
vim.keymap.set("v", "<Up>", "<NOP>", opts)
vim.keymap.set("v", "<Down>", "<NOP>", opts)

vim.keymap.set("n", "<leader>ci", function()
  vim.cmd("write")
  vim.cmd("!python -m importmagic -a %")
  vim.cmd("edit")
end, { desc = "Auto-import (importmagic)" })
