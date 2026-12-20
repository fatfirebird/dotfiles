vim.pack.add({
  "https://github.com/sainnhe/gruvbox-material",
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/j-hui/fidget.nvim",
  "https://github.com/sindrets/diffview.nvim",
  "https://github.com/numToStr/Comment.nvim",
  "https://github.com/smnatale/remark.nvim",
  "https://github.com/zk-org/zk-nvim",

  "https://github.com/folke/flash.nvim",
  "https://github.com/HakonHarnes/img-clip.nvim",
})

vim.g.gruvbox_material_enable_italic = false
vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
vim.cmd.colorscheme("gruvbox-material")

require("config.settings")
require("config.keymap")
require("config.autocmd")
