return {
  "neovim/nvim-lspconfig",
  dependencies = { "saghen/blink.cmp" },
  config = function()
    local keymap = vim.keymap

    keymap.set("n", "<leader>d", function()
      vim.diagnostic.open_float({ scope = "cursor" })
    end)
    keymap.set("n", "<leader>D", function()
      vim.diagnostic.open_float({ scope = "line" })
    end)

    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf })
      end,
    })

    local capabilities = require("blink.cmp").get_lsp_capabilities()

    vim.lsp.config("rust_analyzer", {
      capabilities = capabilities,
      settings = {
        ["rust-analyzer"] = {
          check = {
            command = "clippy",
          },
        },
      },
    })

    vim.lsp.config("clangd", {
      capabilities = capabilities,
      cmd = { "clangd", "--background-index" },
    })

    vim.lsp.config("pyright", {
      capabilities = capabilities,
      settings = {
        python = {
          analysis = {
            typeCheckingMode = "off",
          },
        },
      },
    })

    vim.lsp.config("lua_ls", {
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = {
            globals = { "vim" },
          },
          workspace = {
            library = {
              [vim.fn.expand("$VIMRUNTIME/lua")] = true,
              [vim.fn.stdpath("config") .. "/lua"] = true,
            },
          },
        },
      },
    })

    vim.lsp.config("bashls", {
      capabilities = capabilities,
    })

    vim.lsp.enable({ "clangd", "pyright", "lua_ls", "bashls", "rust_analyzer" })
  end,
}
