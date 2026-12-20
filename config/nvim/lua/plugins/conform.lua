-- auto formatter; LazyVim handles setup, format on save and <leader>cf
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      kotlin = { "ktlint" },
      dart = { "dart_format" },
      json = { "prettierd", "prettier", stop_after_first = true },
      yaml = { "prettierd", "prettier", stop_after_first = true },
      -- the chain of the markdown extra, with prettierd
      markdown = { "prettierd", "markdownlint-cli2", "markdown-toc" },
      javascript = { "prettierd", "prettier", stop_after_first = true },
      javascriptreact = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "prettierd", "prettier", stop_after_first = true },
      python = { "ruff_organize_imports", "ruff_format" },
    },
  },
}
