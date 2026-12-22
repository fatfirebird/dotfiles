require("config.hooks")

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
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/chentoast/marks.nvim",
})

require("config.settings")
require("config.keymap")
require("config.autocmd")

require("zk").setup({ picker = "fzf_lua" })
require("fidget").setup({})
require("Comment").setup()
require("flash").setup()
require("lazydev").setup()
require("marks").setup()

vim.g.gruvbox_material_enable_italic = false
vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
vim.cmd.colorscheme("gruvbox-material")
