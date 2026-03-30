return {
  "peterthecozycoder/locoreview",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "sindrets/diffview.nvim", optional = true },
  },
  opts = {
    review_file = "review.md",
    default_severity = "medium",
    diffview = { enabled = true },
    signs = { enabled = true, priority = 20 },
    picker = { enabled = true, backend = "auto" },
    agent = {
      enabled = true,
      cmd = "codex",
      open_in_split = true,
    },
  },
}
