return {
  "christoomey/vim-tmux-navigator",
  cond = function()
    return vim.env.HERDR_PANE_ID == nil
  end,
  cmd = {
    "TmuxNavigateLeft",
    "TmuxNavigateDown",
    "TmuxNavigateUp",
    "TmuxNavigateRight",
    "TmuxNavigatePrevious",
    "TmuxNavigatorProcessList",
  },
}
