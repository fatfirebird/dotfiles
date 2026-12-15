return {
  "sainnhe/gruvbox-material",
  name = "gruvbox",
  priority = 1000,
  config = function()
    -- Optionally configure and load the colorscheme
    -- directly inside the plugin declaration.
    vim.g.gruvbox_material_enable_italic = false
    vim.g.gruvbox_material_background = "hard"
    vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("GruvboxMaterialDiffviewHighlights", { clear = true }),
      pattern = "gruvbox-material",
      callback = function()
        -- Set only backgrounds so changed text keeps its syntax colors.
        vim.api.nvim_set_hl(0, "DiffviewDiffChange", { bg = "#142B30" })
        vim.api.nvim_set_hl(0, "DiffviewDiffText", { bg = "#374141" })
      end,
    })
    vim.cmd.colorscheme("gruvbox-material")
    vim.cmd([[
      highlight NeoTreeNormal guibg=NONE
      highlight NeoTreeNormalNC guibg=NONE
      highlight NeoTreeEndOfBuffer guibg=NONE
    ]])
  end,
}
