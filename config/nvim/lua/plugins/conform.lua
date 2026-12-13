-- auto formatter; LazyVim handles setup, format on save and <leader>cf
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      kotlin = { "ktlint" },
      dart = { "dart_format" },
      fish = { "fish_indent" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
      lua = { "stylua" },
      python = { "isort", "black" },
    },
  },
}
