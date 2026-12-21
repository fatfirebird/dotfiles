vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
}, { load = true })

-- ts_ls for legacy, tsc for native
local function uses_ts_ls(bufnr)
  for dir in vim.fs.parents(vim.api.nvim_buf_get_name(bufnr)) do
    local pkg = dir .. "/node_modules/typescript/package.json"
    if vim.uv.fs_stat(pkg) then
      return vim.version.parse(vim.json.decode(vim.fn.readblob(pkg)).version).major < 7
    end
  end
  return false
end

for name, state in pairs({ ts_ls = true, tsc = false }) do
  local root_dir = vim.lsp.config[name].root_dir
  vim.lsp.config(name, {
    root_dir = function(bufnr, on_dir)
      if uses_ts_ls(bufnr) == state then
        root_dir(bufnr, on_dir)
      end
    end,
  })
end

-- oxlint bug
local oxlint_root_dir = vim.lsp.config.oxlint.root_dir
vim.lsp.config("oxlint", {
  root_dir = function(bufnr, on_dir)
    oxlint_root_dir(bufnr, function(root)
      if root then
        on_dir(root)
      end
    end)
  end,
})

require("mason").setup()
require("mason-lspconfig").setup()
require("mason-tool-installer").setup({
  ensure_installed = {
    "lua_ls",
    "tsc",
    "ts_ls",
    "html",
    "cssls",
    "jsonls",
    "yamlls",
    "css_variables",
    "marksman",
    "stylua",
  },
})
