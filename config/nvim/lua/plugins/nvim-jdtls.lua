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
        -- jdtls formats on save (conform falls back to the LSP); for a project style
        -- add an Eclipse profile: format = { settings = { url = "file:///path/profile.xml" } }
        format = { enabled = true },
      },
    },
  },
}
