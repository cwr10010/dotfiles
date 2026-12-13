-- parsers in addition to LazyVim's defaults and extras
return {
  "nvim-treesitter/nvim-treesitter",
  init = function()
    vim.filetype.add({ extension = { keymap = "devicetree" } })
  end,
  opts = {
    ensure_installed = { "css", "dart", "devicetree", "dockerfile", "gitignore", "java", "kotlin" },
  },
}
