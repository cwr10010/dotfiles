-- lazygit and zen mode come from snacks
return {
  "folke/snacks.nvim",
  init = function()
    -- keep using an own lazygit config, also on macOS
    local config = vim.fn.expand("$HOME/.config/lazygit/config.yml")
    if vim.env.LG_CONFIG_FILE == nil and vim.fn.filereadable(config) == 1 then
      vim.env.LG_CONFIG_FILE = config
    end

    local command = vim.api.nvim_create_user_command
    command("LazyGit", function()
      Snacks.lazygit()
    end, { desc = "Lazygit" })
    command("LazyGitCurrentFile", function()
      Snacks.lazygit({ cwd = Snacks.git.get_root(vim.api.nvim_buf_get_name(0)) })
    end, { desc = "Lazygit for the current file's repository" })
    command("LazyGitFilter", function()
      Snacks.lazygit.log()
    end, { desc = "Lazygit log" })
    command("LazyGitFilterCurrentFile", function()
      Snacks.lazygit.log_file()
    end, { desc = "Lazygit log of the current file" })
  end,
}
