-- auto formatter; LazyVim handles setup, format on save and <leader>cf
local prettier = { "prettierd", "prettier", stop_after_first = true }

return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      kotlin = { "ktlint" },
      dart = { "dart_format" },
      json = prettier,
      yaml = prettier,
      -- the chain of the markdown extra, with prettierd
      markdown = { "prettierd", "markdownlint-cli2", "markdown-toc" },
      javascript = prettier,
      javascriptreact = prettier,
      typescript = prettier,
      typescriptreact = prettier,
      python = { "ruff_organize_imports", "ruff_format" },
    },
  },
}
