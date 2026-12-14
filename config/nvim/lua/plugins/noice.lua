return {
  "folke/noice.nvim",
  opts = {
    routes = {
      {
        filter = { event = "notify", find = "No Information available" },
        opts = { skip = true },
      },
    },
    presets = {
      lsp_doc_border = true,
    },
  },
}
