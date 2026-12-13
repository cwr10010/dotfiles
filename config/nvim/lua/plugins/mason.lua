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
        "flake8",
        "mypy",
        "ruff",
        "pylint",
        "debugpy",
        "htmlhint",
        "htmlbeautifier",
        "jsonlint",
        "yamllint",
        "latexindent",
        "java-test",
        "vale",
        "markdownlint-cli2",
        "markdown-oxide",
        "tflint",
        "tree-sitter-cli",
      },
    },
  },
}
