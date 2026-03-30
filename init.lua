require("config.lazy")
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

vim.keymap.set("n", "<leader>cf", function()
  require("conform").format({ lsp_fallback = true })
end, { desc = "Format File" })
