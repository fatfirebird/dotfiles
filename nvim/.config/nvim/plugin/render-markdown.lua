vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" }, { load = true })

require("render-markdown").setup({
  completions = {
    lsp = { enabled = true },
    coq = { enabled = true },
  },
  heading = {
    border = true,
    border_virtual = true,
    backgrounds = {
      "RenderMarkdownH6Bg",
      "RenderMarkdownH6Bg",
      "RenderMarkdownH6Bg",
      "RenderMarkdownH6Bg",
      "RenderMarkdownH6Bg",
      "RenderMarkdownH6Bg",
    },
    foregrounds = {
      "RenderMarkdownH1",
      "RenderMarkdownH2",
      "RenderMarkdownH3",
      "RenderMarkdownH4",
      "RenderMarkdownH5",
      "RenderMarkdownH6",
    },
  },
  render_modes = true,
})
