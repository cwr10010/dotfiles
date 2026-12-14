-- linters; LazyVim handles setup and triggering
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters_by_ft = {
      kotlin = { "ktlint" },
      python = { "flake8" },
      json = { "jsonlint" },
      yaml = { "yamllint" },
      markdown = { "markdownlint-cli2", "vale" },
    },
    linters = {
      -- agree with black, which formats on save
      flake8 = { prepend_args = { "--max-line-length=88", "--extend-ignore=E203" } },
    },
  },
}
