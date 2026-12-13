-- LazyVim installs everything in ensure_installed; only additions belong here
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
      ensure_installed = {
        "ktlint",
        "kotlin-debug-adapter",
        "prettier",
        "prettierd",
        "black",
        "isort",
        "mypy",
        "ruff",
        "pylint",
        "debugpy",
        "jsonlint",
        "yamllint",
        "latexindent",
        "vale",
        "markdownlint-cli2",
        "markdown-oxide",
        "tflint",
        "tree-sitter-cli",
      },
    },
  },
}
