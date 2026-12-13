-- needs `dotnet tool install -g EasyDotnet`; brings its own Roslyn server
return {
  "GustavEikaas/easy-dotnet.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  ft = { "cs", "fsharp", "vb" },
  cmd = "Dotnet",
  config = function()
    require("easy-dotnet").setup()
  end,
}
