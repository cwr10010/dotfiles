-- LazyVim's dap.core extra does the setup; here are only adapters and own keys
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
    -- stylua: ignore
    keys = {
      { "<leader>dR", function() require("dap").run_to_cursor() end, desc = "Run to Cursor", },
      { "<leader>dE", function() require("dapui").eval(vim.fn.input "[Expression] > ") end, desc = "Evaluate Input", },
      { "<leader>dC", function() require("dap").set_breakpoint(vim.fn.input "[Condition] > ") end, desc = "Conditional Breakpoint", },
      { "<leader>dU", function() require("dapui").toggle() end, desc = "Toggle UI", },
      { "<leader>db", function() require("dap").step_back() end, desc = "Step Back", },
      { "<leader>dc", function() require("dap").continue() end, desc = "Continue", },
      { "<leader>dd", function() require("dap").disconnect() end, desc = "Disconnect", },
      { "<leader>dg", function() require("dap").session() end, desc = "Get Session", },
      { "<leader>dh", function() require("dap.ui.widgets").hover() end, desc = "Hover Variables", },
      { "<leader>dS", function() require("dap.ui.widgets").scopes() end, desc = "Scopes", },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step Into", },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step Over", },
      { "<leader>dp", function() require("dap").pause() end, desc = "Pause", },
      { "<leader>dq", function() require("dap").close() end, desc = "Quit", },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL", },
      { "<leader>ds", function() require("dap").continue() end, desc = "Start", },
      { "<leader>dt", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint", },
      { "<leader>dx", function() require("dap").terminate() end, desc = "Terminate", },
      { "<leader>du", function() require("dap").step_out() end, desc = "Step Out", },
    },
    opts = function()
      local dap = require("dap")

      dap.adapters.kotlin = {
        type = "executable",
        command = "kotlin-debug-adapter",
      }

      dap.configurations.kotlin = {
        {
          type = "kotlin",
          name = "launch - kotlin",
          request = "launch",
          projectRoot = vim.fn.getcwd() .. "/app",
          mainClass = function()
            return vim.fn.input("file")
          end,
        },
        {
          type = "kotlin",
          name = "attach - kotlin",
          request = "attach",
          projectRoot = vim.fn.getcwd() .. "/app",
          hostName = "localhost",
          port = 5005,
          timeout = 1000,
        },
      }
    end,
  },
  -- <leader>du is "Step Out" here, the UI toggle is <leader>dU
  {
    "rcarriga/nvim-dap-ui",
    keys = { { "<leader>du", false } },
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
