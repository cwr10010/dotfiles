-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- LazyVim already uses 2 spaces
vim.opt.softtabstop = 2

vim.opt.title = true

-- wrapped lines keep their indent
vim.opt.breakindent = true

vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*" })

vim.opt.splitkeep = "cursor"

-- faster CursorHold
vim.opt.updatetime = 50

-- Set completeopt to have a better completion experience
vim.opt.completeopt = { "menuone", "noselect" }

-- Enable access to System Clipboard
vim.opt.clipboard = "unnamed,unnamedplus"

-- open files with all folds expanded
vim.opt.foldlevelstart = 99

-- Always keep 8 lines above/below cursor unless at start/end of file
vim.opt.scrolloff = 8

-- Place a column line
vim.opt.colorcolumn = "80"

-- no plugin needs the Python provider
vim.g.loaded_python3_provider = 0
