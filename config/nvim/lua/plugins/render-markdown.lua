-- render-markdown is only used outside the vault, obsidian.nvim only inside
local vault = require("config.vault")

local function in_vault(buf)
  return vault.contains(vim.api.nvim_buf_get_name(buf))
end

return {
  "MeanderingProgrammer/render-markdown.nvim",
  -- markdown is handled in init, the other filetypes stay as they are
  ft = function(_, filetypes)
    return vim.tbl_filter(function(ft)
      return ft ~= "markdown"
    end, filetypes)
  end,
  opts = {
    -- otherwise taken from ft above, which lacks markdown
    file_types = { "markdown", "norg", "rmd", "org", "codecompanion" },
    ignore = in_vault,
  },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("render_markdown_outside_vault", { clear = true }),
      pattern = "markdown",
      callback = function(event)
        if package.loaded["render-markdown"] or in_vault(event.buf) then
          return
        end
        require("lazy").load({ plugins = { "render-markdown.nvim" } })
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(event.buf) then
            vim.api.nvim_exec_autocmds("FileType", { group = "RenderMarkdown", buffer = event.buf })
          end
        end)
      end,
    })
  end,
}
