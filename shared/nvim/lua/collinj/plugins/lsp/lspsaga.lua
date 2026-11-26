return {
  "glepnir/lspsaga.nvim",
  branch = "main",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    require("lspsaga").setup({
      lightbulb = {
        enable = false,
      },
      scroll_preview = { scroll_down = "<C-f>", scroll_up = "<C-b>" },
      definition = {
        edit = "<CR>",
      },
      ui = {
        colors = {
          normal_bg = "#022746",
        },
      },
    })
  end,
}
