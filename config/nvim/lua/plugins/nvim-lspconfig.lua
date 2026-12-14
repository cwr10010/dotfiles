-- LazyVim sets up the servers; here are only own servers and keys.
-- texlab, terraformls, yamlls and jsonls come from the LazyVim extras.
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ["*"] = {
        keys = {
          { "gR", "<cmd>FzfLua lsp_references<CR>", desc = "References" },
          { "gi", "<cmd>FzfLua lsp_implementations<CR>", desc = "Goto Implementation" },
          { "gt", "<cmd>FzfLua lsp_typedefs<CR>", desc = "Goto Type Definition" },
          { "<leader>rn", vim.lsp.buf.rename, desc = "Rename" },
          { "<leader>xd", vim.diagnostic.open_float, desc = "Line Diagnostics" },
          { "<leader>xD", "<cmd>FzfLua diagnostics_document<CR>", desc = "Buffer Diagnostics" },
          {
            "<leader>rs",
            vim.fn.has("nvim-0.12") == 1 and "<cmd>lsp restart<CR>" or "<cmd>LspRestart<CR>",
            desc = "Restart LSP",
          },
        },
      },
      cssls = {},
      docker_compose_language_service = {},
      dockerls = {},
      gradle_ls = {},
      kotlin_lsp = {},
      kotlin_language_server = { enabled = false }, -- unmaintained, kotlin_lsp is used instead
      pyright = {},
      -- lints and offers fixes; hover stays with pyright
      ruff = {
        on_attach = function(client)
          client.server_capabilities.hoverProvider = false
        end,
      },
      ts_ls = {},
      helm_ls = {
        settings = {
          ["helm-ls"] = {
            valuesFiles = {
              mainValuesFile = "values.yaml",
              lintOverlayValuesFile = "values.lint.yaml",
              additionalValuesFilesGlobPattern = "values*.yaml",
            },
            yamlls = {
              path = "yaml-language-server",
              diagnosticsLimit = 50,
              showDiagnosticsDirectly = false,
              config = { schemas = { kubernetes = "templates/**" }, completion = true, hover = true },
            },
          },
        },
      },
      markdown_oxide = {
        capabilities = { workspace = { didChangeWatchedFiles = { dynamicRegistration = true } } },
      },
      marksman = { enabled = false }, -- markdown_oxide is used instead
    },
  },
}
