-- linters; LazyVim handles setup and triggering
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters_by_ft = {
      kotlin = { "ktlint" },
      python = { "pylint", "mypy", "ruff" },
      fish = { "fish" },
      json = { "jsonlint" },
      yaml = { "yamllint" },
      markdown = { "markdownlint-cli2", "vale" },
    },
  },
}
