-- highlight yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  pattern = "*",
  desc = "highlight selection on yank",
  callback = function()
    vim.hl.hl_op({ timeout = 200, on_visual = true })
  end,
})

-- syntax highlighting for dotenv files
vim.api.nvim_create_autocmd("BufRead", {
  group = vim.api.nvim_create_augroup("dotenv_ft", { clear = true }),
  pattern = { ".env", ".env.*" },
  callback = function()
    vim.bo.filetype = "dosini"
  end,
})

-- override colors
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("GruvboxMaterialDiffviewHighlights", { clear = true }),
  pattern = "gruvbox-material",
  callback = function()
    vim.api.nvim_set_hl(0, "DiffviewDiffChange", { bg = "#142B30" })
    vim.api.nvim_set_hl(0, "DiffviewDiffText", { bg = "#374141" })
  end,
})
