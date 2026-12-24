local opt = vim.opt -- conciseness

-- line numbers
opt.relativenumber = true
opt.number = true

-- tabs and indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- line wrapping
opt.wrap = false

-- search settings
opt.ignorecase = true
opt.smartcase = true

-- cursor line
opt.cursorline = true

-- appearance
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"
opt.fillchars:append({ eob = " " })

-- backspace
opt.backspace = "indent,eol,start"

-- clipboard
opt.clipboard:append("unnamedplus")

-- split windows
opt.splitright = true
opt.splitbelow = true

opt.iskeyword:append("-")

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "asm", "nasm" },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.indentexpr = [[getline(v:lnum) =~? '^\s*\([.A-Za-z_$][.A-Za-z0-9_$]*:\|section\>\|segment\>\|global\>\|extern\>\|default\>\|bits\>\|%\)' ? 0 : shiftwidth()]]
    vim.opt_local.indentkeys = "o,O,<:>,!^F,0=section,0=global,0=extern,0=default,0=bits,0%"
  end,
})
