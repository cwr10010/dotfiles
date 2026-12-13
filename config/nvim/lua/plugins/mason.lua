return {
  "mason-org/mason.nvim",
  dependencies = {
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    local mason = require("mason")
    local mason_lspconfig = require("mason-lspconfig")
    local mason_tool_installer = require("mason-tool-installer")

    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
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
      automatic_installation = true,
    })

    mason_tool_installer.setup({
      ensure_installed = {
        "ktlint",
        "kotlin-debug-adapter",
        "prettier",
        "stylua",
        "black",
        "debugpy",
        "flake8",
        "isort",
        "mypy",
        "ruff",
        "pylint",
        "htmlhint",
        "jsonlint",
        "htmlbeautifier",
        "latexindent",
        "prettierd",
        "java-test",
        "vale",
        "yamllint",
        "markdown-oxide",
        "tflint",
        "tree-sitter-cli",
        "markdownlint-cli2",
      },
    })
  end,
}
