return {
  "akinsho/flutter-tools.nvim",
  dependencies = {
    "RobertBrunhage/flutter-riverpod-snippets",
    "nvim-lua/plenary.nvim",
  },
  config = true,
  ft = "dart",
  -- fails on every dart file without the SDK
  cond = vim.fn.executable("flutter") == 1,
  opts = function()
    return {
      ui = { border = "rounded" },
      debugger = {
        enabled = false,
        run_via_dap = false,
        exception_breakpoints = {},
      },
      outline = { auto_open = true },
      decorations = {
        statusline = { device = true, app_version = true },
      },
      widget_guides = { enabled = true },
      dev_log = { enabled = true, notify_errors = true, open_cmd = "tabedit" },
      lsp = {
        settings = {
          showTodos = true,
          renameFilesWithClasses = "prompt",
          updateImportsOnRename = true,
          completeFunctionCalls = true,
          lineLength = 120,
        },
      },
    }
  end,
}
