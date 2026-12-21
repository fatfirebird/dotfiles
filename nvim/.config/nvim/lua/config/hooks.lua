vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("LuaSnipBuild", { clear = true }),
  callback = function(ev)
    local data = ev.data
    if data.spec.name ~= "LuaSnip" or (data.kind ~= "install" and data.kind ~= "update") then
      return
    end

    local result = vim.system({ "make", "install_jsregexp" }, { cwd = data.path, text = true }):wait()
    if result.code ~= 0 then
      vim.notify("LuaSnip: jsregexp build failed\n" .. result.stderr, vim.log.levels.WARN)
    end
  end,
})
