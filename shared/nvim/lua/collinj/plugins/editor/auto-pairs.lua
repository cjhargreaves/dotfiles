return {
  "jiangmiao/auto-pairs",
  init = function()
    vim.g.AutoPairsMapCR = 0
    vim.keymap.set("i", "<Plug>(AutoPairsCR)", "<C-R>=AutoPairsReturn()<CR>", { silent = true })
  end,
}
