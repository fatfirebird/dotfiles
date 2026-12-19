return {
  "FylerOrg/fyler.nvim",
  cmd = "Fyler",
  keys = {
    {
      "<leader>b",
      function()
        local fyler = require("fyler")
        if fyler.getcwd() then
          fyler.close()
        else
          fyler.open()
        end
      end,
      desc = "Toggle Fyler sidebar",
    },
  },
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    kind = "split_left_most",
    kind_presets = { split_left_most = { width = 30 } },
    follow_current_file = true,
    follow_root_dir = false,
    use_as_default_explorer = false,
    extensions = { git = { enabled = true } },
    integrations = { icon = "nvim_web_devicons" },
    ui = {
      indent_guides = true,
      decorations = {
        enabled = true,
        area = 'column_start'
      },
      --Toggleable with g.
      hidden_items = { switches = { dotfiles = false } },
    },
    mappings = {
      n = {
        -- l expands folders or opens files; L and Enter also close on a file.
        ["h"] = { action = "shrink", args = { parent = true }, desc = "Collapse parent directory" },
        ["l"] = { action = "select", desc = "Open entry" },
        ["L"] = { action = "select", args = { close = true }, desc = "Open entry and close on file" },
        ["<CR>"] = { action = "select", args = { close = true, pick = false }, desc = "Open entry and close on file" },
        ["<C-w>s"] = { action = "select", args = { split = true }, desc = "Open in horizontal split" },
        ["<C-w>v"] = { action = "select", args = { vsplit = true }, desc = "Open in vertical split" },
        ["<C-w>S"] = {
          action = "select",
          args = { split = true, close = true },
          desc = "Open in horizontal split and close",
        },
        ["<C-w>V"] = {
          action = "select",
          args = { vsplit = true, close = true },
          desc = "Open in vertical split and close",
        },
        ["gc"] = {
          action = function(instance)
            local entry = require("fyler.finder").parse_cursor_line(instance)
            if entry then
              vim.fn.chdir(vim.fs.dirname(entry.path))
            end
          end,
          desc = "Set cwd to entry's parent",
        },
      },
    },
  },
}
