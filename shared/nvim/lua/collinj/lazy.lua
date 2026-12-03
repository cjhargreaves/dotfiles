local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { import = "collinj.plugins.ui" },
  { import = "collinj.plugins.editor" },
  { import = "collinj.plugins.completion" },
  { import = "collinj.plugins.lsp" },
}, {
  rocks = { enabled = false },
})
