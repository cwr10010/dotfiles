-- own keys on top of LazyVim's gitsigns setup
return {
  "lewis6991/gitsigns.nvim",
  keys = {
    { "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", desc = "Preview Hunk" },
    { "<leader>gt", "<cmd>Gitsigns toggle_current_line_blame<CR>", desc = "Toggle Line Blame" },
  },
}
