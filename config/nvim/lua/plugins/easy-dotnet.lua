-- needs `dotnet tool install -g EasyDotnet`; brings its own Roslyn server
return {
  "GustavEikaas/easy-dotnet.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  ft = "cs",
  -- project and solution files get easy-dotnet's support too
  event = {
    "BufReadPre *.csproj,*.sln,*.slnx",
    "BufNewFile *.csproj,*.sln,*.slnx",
  },
  cmd = "Dotnet",
  config = function()
    require("easy-dotnet").setup()
  end,
}
