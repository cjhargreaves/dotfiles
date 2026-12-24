local function start_treesitter(buf)
  local ft = vim.bo[buf].filetype
  local lang = vim.treesitter.language.get_lang(ft)
  if lang and pcall(vim.treesitter.language.inspect, lang) then
    vim.treesitter.start(buf, lang)
  end
end

return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    local ok, ts_config = pcall(require, "nvim-treesitter.config")
    if ok then
      ts_config.setup({})
    end

    if vim.fn.executable("tree-sitter") == 1 then
      require("nvim-treesitter").install({ "python", "cpp", "lua", "rust", "bash", "json", "yaml" })
    end

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        start_treesitter(args.buf)
      end,
    })

    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_is_loaded(buf) then
            start_treesitter(buf)
          end
        end
      end,
    })
  end,
}
