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
      completion = {
        trigger = {
          show_on_insert_on_trigger_character = true,
          show_on_x_blocked_trigger_characters = { "'", '"', "(", "{", "[" },
        },
        ghost_text = {
          enabled = true,
        },
      },

      keymap = {
        preset = "default",
      },

      appearance = {
        nerd_font_variant = "mono",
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
