return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = { "L3MON4D3/LuaSnip" },
  opts = {
    keymap = {
      preset = "enter",
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<CR>"] = {
        "accept",
        function()
          local t = function(keys)
            return vim.api.nvim_replace_termcodes(keys, true, false, true)
          end
          vim.api.nvim_feedkeys(t("<Plug>(AutoPairsCR)"), "im", false)
          vim.api.nvim_feedkeys(t("<CR>"), "in", false)
          return true
        end,
      },
    },
    completion = {
      list = { selection = { preselect = false } },
      documentation = { auto_show = true },
    },
    snippets = { preset = "luasnip" },
    sources = {
      default = { "lsp", "snippets", "buffer", "path" },
    },
  },
}
