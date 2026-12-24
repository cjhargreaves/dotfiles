vim.g.tex_flavor = "latex"

local function in_math()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  for _, id in ipairs(vim.fn.synstack(row, math.max(col, 1))) do
    if vim.fn.synIDattr(id, "name"):find("^texMathZone") then
      return true
    end
  end
  return false
end

return {
  "L3MON4D3/LuaSnip",
  config = function()
    local ls = require("luasnip")
    local s, i, t = ls.snippet, ls.insert_node, ls.text_node
    local fmta = require("luasnip.extras.fmt").fmta

    ls.config.setup({ enable_autosnippets = true })

    local function math(trig, body)
      return s({ trig = trig, snippetType = "autosnippet", wordTrig = false }, body, { condition = in_math })
    end

    ls.add_snippets("tex", {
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
  end,
}
