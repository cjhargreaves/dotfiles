# Neovim

## Plugins

- **Plugin manager** — lazy.nvim
- **LSP** — nvim-lspconfig, with Mason installing servers for C/C++, Python, Lua, Bash, and Rust
- **Completion** — blink.cmp with LSP, snippet, buffer, and path sources
- **Snippets** — LuaSnip math autosnippets in `.tex` files
- **Treesitter** — nvim-treesitter parsers for Python, C++, Lua, Rust, Bash, JSON, and YAML
- **Fuzzy finder** — Telescope with fzf-native
- **File explorer** — nvim-tree
- **Statusline** — lualine with flat sections
- **File label** — incline, a floating file name at the top right of each window
- **Color preview** — nvim-highlight-colors paints hex, RGB, HSL, ANSI, and CSS variable colors
- **Theme** — Catppuccin Mocha
- **Icons** — nvim-web-devicons
- **Editing** — auto-pairs
- **Navigation** — vim-tmux-navigator, vim-maximizer

## Requirements

- Neovim >= 0.12
- A [Nerd Font](https://www.nerdfonts.com/)
- The `tree-sitter` CLI, `tar`, `curl`, and a C compiler for building parsers

## Installation

```bash
git clone git@github.com:cjhargreaves/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh nvim
```

lazy.nvim installs all plugins on first launch, and the treesitter parsers install once the `tree-sitter` CLI is on the path.

## Keys

Leader is Space.

- `<leader>e` toggles the file tree
- `<leader>ff` finds files, `<leader>fs` greps
- `<leader>d` shows the diagnostic under the cursor, `<leader>D` the whole line
- `gd` goes to definition
- `<leader>sm` maximizes the current split
