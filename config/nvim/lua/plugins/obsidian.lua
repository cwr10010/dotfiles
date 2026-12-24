-- obsidian.nvim is only used inside the vault, render-markdown only outside
local vault_config = require("config.vault")
local vault = vault_config.path

local keys = {
  { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "New Obsidian note" },
  { "<leader>oo", "<cmd>ObsidianSearch<cr>", desc = "Search Obsidian notes" },
  { "<leader>os", "<cmd>ObsidianQuickSwitch<cr>", desc = "Quick Switch" },
  { "<leader>ob", "<cmd>ObsidianBacklinks<cr>", desc = "Show location list of backlinks" },
  { "<leader>ot", "<cmd>ObsidianTemplate<cr>", desc = "Insert template" },
}

local events = {
  "BufReadPre " .. vault .. "/**.md",
  "BufNewFile " .. vault .. "/**.md",
}

local plugin = {
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  cond = vim.fn.isdirectory(vault) == 1,
  event = events,
  -- started inside the vault: keys work before a note is open
  keys = vault_config.contains(vim.fn.getcwd() .. "/.") and keys or nil,
  config = function(_, opts)
    require("obsidian").setup(opts)
    -- otherwise the keys only exist in notes of the vault
    local function map(buf)
      if vault_config.contains(vim.api.nvim_buf_get_name(buf)) then
        for _, key in ipairs(keys) do
          vim.keymap.set("n", key[1], key[2], { buffer = buf, desc = key.desc })
        end
      end
    end
    vim.api.nvim_create_autocmd("BufEnter", {
      group = vim.api.nvim_create_augroup("obsidian_keys", { clear = true }),
      pattern = "*.md",
      callback = function(event)
        map(event.buf)
      end,
    })
    map(0)
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  -- everything not listed here is obsidian.nvim's default
  opts = {
    workspaces = {
      { name = "notes", path = vault },
    },
    daily_notes = {
      folder = "Dailies",
      alias_format = "%-d. %B %Y",
    },
    -- blink.compat serves the nvim-cmp sources, which are only registered with this set
    completion = { nvim_cmp = true },
    -- own mappings replace the defaults (no <cr> smart action)
    mappings = {
      ["gf"] = {
        action = function()
          return require("obsidian").util.gf_passthrough()
        end,
        opts = { noremap = false, expr = true, buffer = true },
      },
      ["<leader>ch"] = {
        action = function()
          return require("obsidian").util.toggle_checkbox()
        end,
        opts = { buffer = true },
      },
    },
    -- ID "<timestamp>-<title as slug>", or 4 random letters without a title
    note_id_func = function(title)
      local suffix = ""
      if title ~= nil then
        suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
      else
        for _ = 1, 4 do
          suffix = suffix .. string.char(math.random(65, 90))
        end
      end
      return tostring(os.time()) .. "-" .. suffix
    end,
    image_name_func = function()
      return string.format("%s-", os.time())
    end,
    -- the title becomes an alias; fields added by hand are kept
    note_frontmatter_func = function(note)
      if note.title then
        note:add_alias(note.title)
      end
      local out = { id = note.id, aliases = note.aliases, tags = note.tags }
      if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
        for k, v in pairs(note.metadata) do
          out[k] = v
        end
      end
      return out
    end,
    templates = { subdir = "templates" },
    follow_url_func = vim.ui.open,
    picker = {
      name = "fzf-lua",
      mappings = { new = "<C-x>", insert_link = "<C-l>" },
    },
  },
}

local completion = {
  "saghen/blink.cmp",
  optional = true,
  opts = function(_, opts)
    if vim.fn.isdirectory(vault) == 0 then
      return
    end
    -- obsidian registers nvim-cmp sources, blink.compat makes them usable
    local sources = { "obsidian", "obsidian_new", "obsidian_tags" }
    opts.sources.providers = opts.sources.providers or {}
    for _, name in ipairs(sources) do
      opts.sources.providers[name] = {
        name = name,
        module = "blink.compat.source",
        -- only for notes inside the vault
        enabled = function()
          return vault_config.contains(vim.api.nvim_buf_get_name(0))
        end,
      }
    end
    opts.sources.per_filetype = opts.sources.per_filetype or {}
    opts.sources.per_filetype.markdown = vim.list_extend({ inherit_defaults = true }, sources)
  end,
}

return { plugin, completion }
