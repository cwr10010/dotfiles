-- auto completion library
return {
  {
    "saghen/blink.compat",
    version = "*",
    lazy = true,
    opts = {},
  },
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "default",
      },

      signature = {
        enabled = true,
      },

      sources = {
        providers = {
          path = {
            opts = {
              get_cwd = function(_)
                return vim.fn.getcwd()
              end,
            },
          },
        },
      },
    },
  },
}
