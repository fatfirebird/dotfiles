vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("LuaSnipBuild", { clear = true }),
  callback = function(ev)
    local data = ev.data
    if data.spec.name ~= "LuaSnip" or (data.kind ~= "install" and data.kind ~= "update") then
      return
    end

    local result = vim.system({ "make", "install_jsregexp" }, { cwd = data.path, text = true }):wait()
    if result.code ~= 0 then
      vim.notify("LuaSnip: jsregexp build failed\n" .. result.stderr, vim.log.levels.WARN)
    end
  end,
})

vim.pack.add({
  "https://github.com/hrsh7th/nvim-cmp",
  "https://github.com/hrsh7th/cmp-nvim-lsp",
  "https://github.com/hrsh7th/cmp-buffer",
  "https://github.com/hrsh7th/cmp-path",
  "https://github.com/hrsh7th/cmp-cmdline",
  { src = "https://github.com/L3MON4D3/LuaSnip", version = vim.version.range("2.x") },
  "https://github.com/saadparwaiz1/cmp_luasnip",
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/onsails/lspkind.nvim",
}, { load = true })

local cmp = require("cmp")
local luasnip = require("luasnip")

vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  window = { completion = { max_height = 16 } },
  formatting = {
    format = require("lspkind").cmp_format({
      mode = "symbol",
      maxwidth = 50,
      ellipsis_char = "...",
    }),
  },
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-k>"] = cmp.mapping.select_prev_item(),
    ["<C-j>"] = cmp.mapping.select_next_item(),
    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
    ["<C-d>"] = cmp.mapping.scroll_docs(4),
    ["<C-e>"] = cmp.mapping.complete(),
    ["<C-Esc>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = false }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "buffer" },
    { name = "path" },
  }),
})

cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = "buffer" } },
})

cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  formatting = { fields = { "abbr", "menu" } },
  sources = cmp.config.sources({
    { name = "path" },
  }, {
    { name = "cmdline" },
  }),
  matching = { disallow_symbol_nonprefix_matching = false },
})
