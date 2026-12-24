return {
  "williamboman/mason.nvim",
  dependencies = { "williamboman/mason-lspconfig.nvim" },
  config = function()
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = { "clangd", "pyright", "lua_ls", "bashls", "rust_analyzer" },
      automatic_enable = false,
    })
  end,
}
