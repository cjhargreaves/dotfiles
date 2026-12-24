return {
  "b0o/incline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local devicons = require("nvim-web-devicons")

    require("incline").setup({
      render = function(props)
        local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
        if filename == "" then
          filename = "[No Name]"
        end
        local icon, color = devicons.get_icon_color(filename)
        local modified = vim.bo[props.buf].modified
        return {
          modified and { "● ", group = "DiagnosticWarn" } or "",
          icon and { icon, " ", guifg = color } or "",
          { filename, gui = "bold" },
        }
      end,
    })
  end,
}
