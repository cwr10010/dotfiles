-- Helm only inside real Helm charts, everything else stays plain YAML.
--
-- vim-helm is only used for its syntax file. Its own filetype detection is
-- not used, because it marks EVERY values*.yaml as `yaml.helm-values` (helm_ls
-- would attach to plain YAML) and it is only sourced together with the plugin.
-- Detection is done here, in vim.filetype.add, and returns nil (= normal
-- detection: yaml, yamlls, yamllint, prettierd, ...) for everything that is
-- not part of a chart:
--   <chart>/templates/**.{yaml,yml,tpl,txt} with <chart>/Chart.yaml -> helm
--   helmfile*.yaml, *.gotmpl                                         -> helm
--   values*.yaml with Chart.yaml in the same directory               -> yaml.helm-values
local function exists(path)
  return vim.uv.fs_stat(path) ~= nil
end

-- true if `path` lies below <chart>/templates/ and <chart>/Chart.yaml exists
local function in_chart_templates(path)
  for dir in vim.fs.parents(path) do
    if vim.fs.basename(dir) == "templates" and exists(vim.fs.dirname(dir) .. "/Chart.yaml") then
      return true
    end
  end
  return false
end

return {
  "towolf/vim-helm",
  -- no `ft` here: lazy.nvim would source the plugin's ftdetect at startup
  event = "FileType helm",
  init = function()
    vim.filetype.add({
      extension = {
        gotmpl = "helm",
      },
      filename = {
        ["helmfile.yaml"] = "helm",
        ["helmfile.yml"] = "helm",
      },
      pattern = {
        [".*/helmfile[%w_%-]*%.ya?ml"] = "helm",
        [".*/templates/.*"] = function(path)
          if path:match("%.ya?ml$") or path:match("%.tpl$") or path:match("%.txt$") then
            if in_chart_templates(path) then
              return "helm"
            end
          end
        end,
        [".*/values[%w_%.%-]*%.ya?ml"] = function(path)
          if exists(vim.fs.dirname(path) .. "/Chart.yaml") then
            return "yaml.helm-values"
          end
        end,
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("own_helm", { clear = true }),
      pattern = "helm",
      callback = function()
        vim.bo.commentstring = "{{/* %s */}}"
      end,
    })
  end,
  config = function()
    -- ftdetect of vim-helm is sourced when the plugin loads: remove its unconditional values*.yaml rule
    vim.api.nvim_clear_autocmds({
      group = "filetypedetect",
      event = { "BufRead", "BufNewFile" },
      pattern = "values*.yaml",
    })
  end,
}
