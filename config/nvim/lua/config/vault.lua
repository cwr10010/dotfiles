-- the Obsidian vault; set OBSIDIAN_VAULT if it lives somewhere else
local M = {}

M.path = vim.fs.normalize(vim.env.OBSIDIAN_VAULT or "~/Documents/Obsidian")

local function real(path)
  return vim.uv.fs_realpath(path) or path
end

--- whether a file is inside the vault
function M.contains(file)
  if file == "" then
    return false
  end
  local dir = real(vim.fs.dirname(vim.fs.abspath(file)))
  return vim.startswith(dir .. "/", real(M.path) .. "/")
end

return M
