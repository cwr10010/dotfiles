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
        "ruff",
        "debugpy",
        "js-debug-adapter",
        "yamllint",
        "latexindent",
        "vale",
      },
    },
  },
}
