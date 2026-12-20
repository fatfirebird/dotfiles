-- FZF
vim.keymap.set("n", "<leader>p", "<cmd>FzfLua files<CR>", { desc = "FZF find files" })
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "FZF find files (2)" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "FZF live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { desc = "FZF buffers" })
vim.keymap.set("n", "<leader>fc", "<cmd>FzfLua commands<CR>", { desc = "FZF find command" })
vim.keymap.set("n", "<leader>fs", "<cmd>FzfLua blines<CR>", { desc = "Fuzzy find in current buffer" })
vim.keymap.set("n", "<leader>fy", "<cmd>FzfLua registers<CR>", { desc = "Fuzzy find registers" })
vim.keymap.set("n", "<leader>f\"", "<cmd>FzfLua registers<CR>", { desc = "Fuzzy find registers" })
vim.keymap.set("n", "<leader>fm", "<cmd>FzfLua marks<CR>", { desc = "Fuzzy find marks" })

-- Windows
vim.keymap.set("n", "<leader-h>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<leader-j>", "<C-w>j", { desc = "Move to split below" })
vim.keymap.set("n", "<leader-k>", "<C-w>k", { desc = "Move to split above" })
vim.keymap.set("n", "<leader-l>", "<C-w>l", { desc = "Move to right split" })

vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split vertically" })
vim.keymap.set("n", "<leader>wh", "<C-w>s", { desc = "Split horizontally" })
vim.keymap.set("n", "<leader>ws", "<C-w>v", { desc = "Split horizontally" })
vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<leader>wx", ":close<CR>", { desc = "Close current split" })
vim.keymap.set("n", "<leader>wr", "<C-w>r", { desc = "Rotate splits" })

vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Tabs
vim.keymap.set("n", "<leader>tn", ":tabnew<CR>", { desc = "New tab" })
vim.keymap.set("n", "<leader>tc", ":tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tx", ":tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tl", ":tabnext<CR>", { desc = "Next tab" })
vim.keymap.set("n", "<leader>th", ":tabprevious<CR>", { desc = "Previous tab" })

for i = 1, 9 do
  vim.keymap.set("n", string.format("<leader>t%i", i), string.format("%igt", i), { desc = "Go to tab N" })
end

-- Terminal
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Multicursor
vim.keymap.set("n", "<c-q>", function()
  local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    -- Buffer local mappings.
    local opts = { buffer = ev.buf }

    -- Lsp go to X
    vim.keymap.set("n", "gd", "<cmd>FzfLua lsp_definitions<CR>", opts)
    vim.keymap.set("n", "gi", "<cmd>FzfLua lsp_incoming_calls<CR>", opts)
    vim.keymap.set("n", "go", "<cmd>FzfLua lsp_outgoing_calls<CR>", opts)
    vim.keymap.set("n", "gr", "<cmd>FzfLua lsp_references<CR>", opts)
    vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua lsp_references<CR>", opts)
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, opts)

    -- Diagnostics
    vim.keymap.set("n", "<leader>d", "<cmd>FzfLua diagnostics_document<CR>", opts)
    vim.keymap.set("n", "D", vim.diagnostic.open_float, opts) -- show diagnostics for line

    -- Workspaces
    vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set("n", "<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)

    -- Other
    vim.keymap.set("n", "<leader>k", vim.lsp.buf.signature_help, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<leader>.", vim.lsp.buf.code_action, opts)

    -- format
    vim.keymap.set("n", "<leader>F", function()
      require("conform").format({
        lsp_fallback = false,
        async = false,
        timeout_ms = 500,
      })
    end, opts)
  end,
})

-- Flash
vim.keymap.set({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Flash" })
vim.keymap.set({ "n", "x", "o" }, "S", function()
  require("flash").treesitter()
end, { desc = "Flash Treesitter" })
vim.keymap.set("o", "r", function()
  require("flash").remote()
end, { desc = "Remote Flash" })
vim.keymap.set({ "o", "x" }, "R", function()
  require("flash").treesitter_search()
end, { desc = "Treesitter Search" })
vim.keymap.set("c", "<c-s>", function()
  require("flash").toggle()
end, { desc = "Toggle Flash Search" })

-- zk
vim.keymap.set("n", "<leader>fzn", "<Cmd>ZkNotes { sort = { 'modified' } }<CR>", { desc = "Zk find notes" })
vim.keymap.set("n", "<leader>fzt", "<Cmd>ZkTags<CR>", { desc = "Zk find tags" })
vim.keymap.set("n", "<leader>fzl", "<Cmd>ZkLinks<CR>", { desc = "Zk find links" })
vim.keymap.set("n", "<leader>znt", "<Cmd>ZkNew<CR>", { desc = "Zk new note" })
vim.keymap.set("n", "<leader>zl", "<Cmd>ZkInsertLink<CR>", { desc = "Zk insert link" })
