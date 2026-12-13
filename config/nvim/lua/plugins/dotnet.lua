-- the LazyVim dotnet extra is only used for C#, F# is switched off.
-- The language server is the Roslyn one from easy-dotnet, not omnisharp.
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
        return tool ~= "fantomas"
      end, opts.ensure_installed or {})
    end,
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft.fsharp = nil
    end,
  },
}
