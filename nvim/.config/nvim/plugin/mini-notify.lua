vim.pack.add({ "https://github.com/echasnovski/mini.notify" })

require("mini.notify").setup({
  stages = "fade_in_slide_out",
  render = "default",
  timeout = 3000,
  keep_last = true,
})
