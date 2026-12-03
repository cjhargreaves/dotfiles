vim.filetype.add({ extension = { mdx = "markdown" } })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    vim.opt_local.conceallevel = 2
    vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = true })
    vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = true })
  end,
})

local function in_math()
  local has_parser, parser = pcall(vim.treesitter.get_parser, 0)
  if not has_parser or not parser then
    return false
  end
  parser:parse(true)
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local ok, node = pcall(vim.treesitter.get_node, { pos = { row - 1, math.max(col - 1, 0) }, ignore_injections = false })
  if not ok then
    return false
  end
  while node do
    local ty = node:type()
    if ty == "latex_block" or ty == "inline_formula" or ty == "displayed_equation" then
      return true
    end
    node = node:parent()
  end
  return false
end

local function add_math_snippets()
  local ls = require("luasnip")
  local s, i, t = ls.snippet, ls.insert_node, ls.text_node
  local fmta = require("luasnip.extras.fmt").fmta

  ls.config.setup({ enable_autosnippets = true })

  local function math(trig, body)
    return s({ trig = trig, snippetType = "autosnippet", wordTrig = false }, body, { condition = in_math })
  end

  ls.add_snippets("markdown", {
    s({ trig = "mk", snippetType = "autosnippet" }, fmta("$<>$", { i(1) })),
    s({ trig = "dm", snippetType = "autosnippet" }, fmta("$$\n<>\n$$", { i(1) })),
    math("ff", fmta("\\frac{<>}{<>}", { i(1), i(2) })),
    math("sq", fmta("\\sqrt{<>}", { i(1) })),
    math("bb", fmta("\\mathbf{<>}", { i(1) })),
    math("abar", t("\\bar{\\alpha}_t")),
    math("NN", fmta("\\mathcal{N}(<>; <>, <>)", { i(1), i(2), i(3) })),
  })

  vim.keymap.set({ "i", "s" }, "<C-l>", function()
    if ls.jumpable(1) then
      ls.jump(1)
    end
  end, { silent = true })
end

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons", "L3MON4D3/LuaSnip" },
    config = function()
      local ok, ts = pcall(require, "nvim-treesitter")
      if ok and ts.install then
        ts.install({ "markdown", "markdown_inline", "latex" })
      end

      require("render-markdown").setup({
        latex = { enabled = true },
      })

      add_math_snippets()
    end,
  },
}
