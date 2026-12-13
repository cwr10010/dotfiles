-- jdtls is set up by the LazyVim java extra; only own settings here
return {
  "mfussenegger/nvim-jdtls",
  opts = {
    settings = {
      java = {
        signatureHelp = { enabled = true },
        maven = { downloadSources = true },
        referencesCodeLens = { enabled = true },
        references = { includeDecompiledSources = true },
        format = { enabled = false },
      },
    },
  },
}
