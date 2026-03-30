return {
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("diffview").setup({})

      vim.keymap.set("n", "<leader>dv", "<cmd>DiffviewOpen origin/master...HEAD<CR>", {
        desc = "Open diff vs master",
      })

      vim.keymap.set("n", "<leader>dc", "<cmd>DiffviewClose<CR>", {
        desc = "Close diffview",
      })

      vim.keymap.set("n", "<leader>dh", "<cmd>DiffviewFileHistory %<CR>", {
        desc = "File history",
      })
    end,
  },
}
