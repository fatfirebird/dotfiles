vim.pack.add({ "https://github.com/stevearc/conform.nvim" }, { load = true })

local conform = require("conform")

local js_formatters = { "oxfmt", "biome", "prettierd", "prettier", stop_after_first = true }

conform.setup({
  formatters_by_ft = {
    javascript = js_formatters,
    javascriptreact = js_formatters,
    typescript = js_formatters,
    typescriptreact = js_formatters,
    svelte = js_formatters,
    css = { "prettier", "stylelint" },
    scss = { "prettier", "stylelint" },
    html = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    graphql = { "prettier" },
    liquid = { "prettier" },
    lua = { "stylua" },
  },
  format_on_save = {
    timeout_ms = 5000,
    lsp_format = "fallback",
  },
  formatters = {
    biome = {
      require_cwd = true,
    },
    oxfmt = {
      condition = function(_, ctx)
        return vim.fs.root(ctx.dirname, {
          ".oxfmtrc.json",
          ".oxfmtrc.jsonc",
          "oxfmt.config.ts",
          "oxfmt.config.mts",
        }) ~= nil
      end,
    },
    prettier = {
      condition = function(_, ctx)
        return vim.fs.find({
          ".prettierrc",
          ".prettierrc.json",
          ".prettierrc.yml",
          ".prettierrc.yaml",
          ".prettierrc.json5",
          ".prettierrc.js",
          ".prettierrc.cjs",
          ".prettierrc.mjs",
          ".prettierrc.toml",
          "prettier.config.js",
          "prettier.config.cjs",
          "prettier.config.mjs",
        }, { path = ctx.dirname, upward = true })[1] ~= nil
      end,
    },
    stylelint = {
      command = "stylelint",
      args = {
        "--fix",
        "--stdin",
        "--stdin-filename",
        "$FILENAME",
      },
      stdin = true,
      exit_codes = { 0, 1, 2 },
      cwd = require("conform.util").root_file({
        "stylelint.config.js",
        ".stylelintrc.json",
        ".stylelintrc.js",
        "package.json",
      }),
    },
  },
})
