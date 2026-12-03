return {
  {
    "saghen/blink.cmp",
    opts = {
      sources = {
        default = { "lsp", "path", "snippets" },
      },
      keymap = {
        preset = "default",
        ["<CR>"] = { "fallback" },
        ["<C-y>"] = { "select_and_accept" },
      },
      completion = {
        list = {
          selection = {
            preselect = false,
            auto_insert = false,
          },
        },
      },
    },
  },
}
