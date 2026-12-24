return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local mauve = "#CBA6F7"
    local pink = "#F5C2E7"
    local peach = "#FAB387"
    local lavender = "#B4BEFE"
    local ink = "#11111B"
    local muted = "#7F849C"

    local function mode(color)
      return {
        a = { fg = ink, bg = color, gui = "bold" },
        b = { fg = lavender, bg = "NONE" },
        c = { fg = muted, bg = "NONE" },
      }
    end

    require("lualine").setup({
      options = {
        theme = {
          normal = mode(mauve),
          insert = mode(pink),
          visual = mode(peach),
          replace = mode(peach),
          command = mode(mauve),
          inactive = {
            a = { fg = muted, bg = "NONE" },
            b = { fg = muted, bg = "NONE" },
            c = { fg = muted, bg = "NONE" },
          },
        },
        component_separators = "",
        section_separators = "",
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = { "diagnostics" },
        lualine_x = {},
        lualine_y = { "filetype" },
        lualine_z = { "location" },
      },
    })
  end,
}
