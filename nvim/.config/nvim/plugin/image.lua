vim.pack.add({ "https://github.com/3rd/image.nvim" })

require("image").setup({
  backend = "kitty",
  kitty_method = "normal",
  processor = "magick_cli",
  tmux_show_only_in_active_window = true,
  window_overlap_clear_enabled = true,
  window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = true,
      only_render_image_at_cursor = true,
    },
  },
})
