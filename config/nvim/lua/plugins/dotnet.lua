-- the LazyVim dotnet extra is only used for C#, F# is switched off.
-- Language server and debugger come from easy-dotnet, not from Mason.
-- No csharpier: C# is formatted by the language server following .editorconfig.
return {
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { fsautocomplete = { enabled = false }, omnisharp = { enabled = false } } },
  },
  { "Hoffs/omnisharp-extended-lsp.nvim", enabled = false },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(tool)
        return not vim.tbl_contains({ "fantomas", "netcoredbg", "csharpier" }, tool)
      end, opts.ensure_installed or {})
    end,
  },
  -- easy-dotnet bundles netcoredbg, drop the extra's entries for Mason's one
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      dap.adapters.netcoredbg = nil
      for _, lang in ipairs({ "cs", "fsharp", "vb" }) do
        dap.configurations[lang] = vim.tbl_filter(function(config)
          return config.type ~= "netcoredbg"
        end, dap.configurations[lang] or {})
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft.fsharp = nil
      opts.formatters_by_ft.cs = nil
    end,
  },
}
