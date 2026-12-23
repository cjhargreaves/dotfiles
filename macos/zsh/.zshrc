# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git)
source $ZSH/oh-my-zsh.sh

# paths
export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/opt/python/libexec/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH=/Users/cjh/.opencode/bin:$PATH

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"

# keybinds
bindkey "^[b" backward-word
bindkey "^[f" forward-word
bindkey "^[[1;3D" backward-word
bindkey "^[[1;3C" forward-word

# hooks
autoload -Uz add-zsh-hook
_disable_mouse() { printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l' }
add-zsh-hook precmd _disable_mouse

# aliases
term-setname() { kitten @ set-tab-title "$*"; }

alias tt=term-setname
alias icat='kitten icat'
alias ls='gls --color=auto --hide=Library --hide=Documents --hide=Movies --hide=Music --hide=Pictures --hide=Public --hide=Applications'
alias claude-sync='rsync -av collin@arch-desktop:~/.claude/rules/ ~/.dotfiles/shared/claude/rules/'

export CLAUDE_HL_THEME=tokyonight
alias claude='claude-hl'

# local overrides
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# cs164 
cs164pull() {
  local host=cs164
  case "$1" in
    -c) host=cs164; shift ;;
    -a) host=cs164-ashby; shift ;;
  esac
  rsync -av "$host:~/$1/" "$HOME/Work/School/cs164/$1/"
}
cs164push() { rsync -av "$HOME/Work/School/cs164/homework/$1/" "cs164:~/$1/"; }
cs164submission() { local hw="hw${1#hw}"; rsync -av "cs164:~/$hw/submit-$hw.zip" "$HOME/Downloads/"; }



# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/Users/cjh/.opam/opam-init/init.zsh' ]] || source '/Users/cjh/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration
