-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

local group = vim.api.nvim_create_augroup("own_spell", { clear = true })

-- LazyVim already turns spell on for text, markdown, gitcommit, plaintex and typst
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "tex" },
  callback = function()
    vim.opt_local.spell = true
  end,
})

-- Comments in all languages: treesitter marks only comments (and docstrings) as
-- spell regions, so code and strings stay quiet. Without a treesitter highlighter
-- spell would check the whole buffer, so it is not turned on there.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" then
      return
    end
    -- treesitter starts in its own FileType autocmd, check after it
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(ev.buf) or not vim.treesitter.highlighter.active[ev.buf] then
        return
      end
      local win = vim.fn.bufwinid(ev.buf)
      if win ~= -1 then
        vim.wo[win].spell = true
      end
    end)
  end,
})
