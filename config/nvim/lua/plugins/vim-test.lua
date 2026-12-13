return {
  "vim-test/vim-test",
  dependencies = {
    "preservim/vimux",
  },
  cmd = { "TestNearest", "TestFile", "TestSuite", "TestLast", "TestVisit" },
  keys = {
    { "<leader>tt", "<cmd>TestNearest<cr>", desc = "Test Nearest" },
    { "<leader>tT", "<cmd>TestFile<cr>", desc = "Test File" },
    { "<leader>ta", "<cmd>TestSuite<cr>", desc = "Test Suite" },
    { "<leader>tl", "<cmd>TestLast<cr>", desc = "Test Last" },
    { "<leader>tg", "<cmd>TestVisit<cr>", desc = "Test Visit" },
  },
  init = function()
    vim.g["test#strategy"] = "vimux"
  end,
}
