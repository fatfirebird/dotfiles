if vim.env.HERDR_PANE_ID == nil then
  vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" }, { load = true })
  vim.keymap.set("n", "<c-h>", ":TmuxNavigateLeft<cr>", { desc = "tmux navigator left" })
  vim.keymap.set("n", "<c-j>", ":TmuxNavigateDown<cr>", { desc = "tmux navigator down" })
  vim.keymap.set("n", "<c-k>", ":TmuxNavigateUp<cr>", { desc = "tmux navigator up" })
  vim.keymap.set("n", "<c-l>", ":TmuxNavigateRight<cr>", { desc = "tmux navigator right" })
  vim.keymap.set("n", "<c-\\>", ":TmuxNavigatePrevious<cr>", { desc = "tmux navigator previous" })
else
  vim.pack.add({ "https://github.com/bojackduy/nvim-herdr-navigation" })
  local plugin = vim.pack.get({ "nvim-herdr-navigation" })[1]
  vim.opt.rtp:prepend(plugin.path .. "/nvim-herdr-navigation")
  require("herdr-navigation").setup({
    keybindings = {
      left = "<C-h>",
      down = "<C-j>",
      up = "<C-k>",
      right = "<C-l>",
    },
  })
end
