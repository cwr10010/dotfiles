-- LazyVim's dap.core extra does setup and keys; here are adapters and a few extras
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      { "theHamsta/nvim-dap-virtual-text", opts = { commented = true } },
      { "Mgenuit/nvim-dap-kotlin", config = true },
      {
        "mfussenegger/nvim-dap-python",
        ft = "python",
        config = function()
          require("dap-python").setup("~/.local/share/nvim/mason/packages/debugpy/venv/bin/python")
        end,
      },
    },
    -- only what LazyVim's dap.core keys don't cover
    -- stylua: ignore
    keys = {
      { "<leader>dR", function() require("dap").step_back() end, desc = "Step Back (reverse)" },
      { "<leader>dE", function() require("dapui").eval(vim.fn.input "[Expression] > ") end, desc = "Evaluate Input" },
      { "<leader>dS", function() require("dap.ui.widgets").sidebar(require("dap.ui.widgets").scopes).open() end, desc = "Scopes" },
      { "<leader>dd", function() require("dap").disconnect() end, desc = "Disconnect" },
      { "<leader>dq", function() require("dap").close() end, desc = "Quit" },
    },
    opts = function()
      local dap = require("dap")

      -- evaluated when a session starts, so it follows :cd
      local function project_root()
        return vim.fn.getcwd() .. "/app"
      end

      dap.adapters.kotlin = {
        type = "executable",
        command = "kotlin-debug-adapter",
      }

      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = { command = "js-debug-adapter", args = { "${port}" } },
      }

      -- TypeScript needs compiled output with source maps or a runtime like tsx
      for _, ft in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
        dap.configurations[ft] = {
          {
            type = "pwa-node",
            request = "launch",
            name = "launch - current file",
            program = "${file}",
            cwd = "${workspaceFolder}",
          },
          {
            type = "pwa-node",
            request = "attach",
            name = "attach - node process",
            processId = require("dap.utils").pick_process,
            cwd = "${workspaceFolder}",
          },
        }
      end

      dap.configurations.kotlin = {
        {
          type = "kotlin",
          name = "launch - kotlin",
          request = "launch",
          projectRoot = project_root,
          mainClass = function()
            return vim.fn.input("Main class: ")
          end,
        },
        {
          type = "kotlin",
          name = "attach - kotlin",
          request = "attach",
          projectRoot = project_root,
          hostName = "localhost",
          port = 5005,
          timeout = 1000,
        },
      }
    end,
  },
  -- adapters are configured above and by the extras, don't add default ones
  {
    "jay-babu/mason-nvim-dap.nvim",
    optional = true,
    opts = function(_, opts)
      opts.automatic_installation = false
      opts.handlers = nil
    end,
  },
}
