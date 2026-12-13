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
  -- language servers; needs its own config as long as nvim-lspconfig.lua replaces LazyVim's
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "lua_ls",
        "gradle_ls",
        "kotlin_language_server",
        "docker_compose_language_service",
        "dockerls",
        "cssls",
        "ts_ls",
        "helm_ls",
        "yamlls",
        "pyright",
        "jdtls",
        "omnisharp",
      },
    },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)
    end,
  },
}
