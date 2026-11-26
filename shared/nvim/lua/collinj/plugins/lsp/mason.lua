return {
  "williamboman/mason.nvim",
  dependencies = { "williamboman/mason-lspconfig.nvim" },
  config = function()
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "clangd",
        "jdtls",
        "ts_ls",
        "rust_analyzer",
        "pyright",
        "bashls",
        "jsonls",
        "yamlls",
        "sqlls",
      },
      automatic_installation = true,
    })
  end,
}
