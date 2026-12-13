-- chat with the AI CLI of this machine. Not the lazyvim extra ai.sidekick: that
-- loads the plugin at startup for the statusline and adds Copilot suggestions

-- every machine has one of the two
local function tool()
  return vim.fn.executable("claude") == 1 and "claude" or "copilot"
end

local function send(opts)
  opts.name = tool()
  require("sidekick.cli").send(opts)
end

return {
  "folke/sidekick.nvim",
  -- chat only, next edit suggestions would need Copilot
  opts = { nes = { enabled = false } },
  keys = {
    { "<leader>a", "", desc = "+ai", mode = { "n", "x" } },
    {
      "<leader>aa",
      function()
        require("sidekick.cli").toggle({ name = tool() })
      end,
      desc = "Toggle AI Chat",
    },
    {
      "<c-.>",
      function()
        require("sidekick.cli").focus({ name = tool() })
      end,
      mode = { "n", "t", "i", "x" },
      desc = "Focus AI Chat",
    },
    {
      "<leader>at",
      function()
        send({ msg = "{this}" })
      end,
      mode = { "x", "n" },
      desc = "Send This",
    },
    {
      "<leader>af",
      function()
        send({ msg = "{file}" })
      end,
      desc = "Send File",
    },
    {
      "<leader>av",
      function()
        send({ msg = "{selection}" })
      end,
      mode = { "x" },
      desc = "Send Visual Selection",
    },
    {
      "<leader>ap",
      function()
        require("sidekick.cli").prompt(function(_, text)
          if text then
            send({ text = text })
          end
        end)
      end,
      mode = { "n", "x" },
      desc = "Select Prompt",
    },
  },
}
