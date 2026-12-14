-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "<leader>S|", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
vim.keymap.set("n", "<leader>S-", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
vim.keymap.set("n", "<leader>S=", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
vim.keymap.set("n", "<leader>Sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

vim.keymap.set("n", "<leader>nd", "<cmd>NoiceDismiss<CR>", { desc = "Dismiss Noice Message" })

vim.keymap.set("n", "<leader>m", "<cmd>Mason<CR>", { desc = "Mason" })

vim.keymap.set("n", "<leader>sm", function() Snacks.zen.zoom() end, { desc = "Maximize/minimize a split" })

vim.keymap.set("n", "<leader>Z", function() Snacks.zen() end, { desc = "Toggle Zen Mode" })

vim.keymap.set("n", "<leader>su", function() Snacks.picker.undo() end, { desc = "Undo History" })

-- same formatters as on save
vim.keymap.set({ "n", "x" }, "<leader>bf", function()
  LazyVim.format({ force = true })
end, { desc = "Format Buffer" })
