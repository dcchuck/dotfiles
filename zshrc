# Homebrew for packages (macOS)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# OrbStack-provided Docker and Kubernetes CLIs (fallback when not managed by mise)
if [[ -d "$HOME/.orbstack/bin" ]]; then
  export PATH="$PATH:$HOME/.orbstack/bin"
fi

# mise-en-place for developer tooling
eval "$(mise activate zsh)"
alias m="mise"

# use my personal theme
ZSH_THEME="my"
# Use case sensitve completion
CASE_SENSITIVE="true"

# installed via bin/setup
plugins=(git zsh-autosuggestions virtualenv)
bindkey '^K' autosuggest-accept

# this actually loads the plugins and does some other oh-my-zsh stuff
export ZSH=$HOME/.oh-my-zsh
source $ZSH/oh-my-zsh.sh

# Alias Section
# Form
alias o="open"
alias e="vim"
alias n="pnpm"
alias bs="brew services"
alias dc="docker compose"
alias lb=lbranch
alias c=claude
alias b=brew
alias x='codex'
# Function
if [[ "$(uname -s)" == Darwin ]]; then
  alias flushdns="sudo killall -HUP mDNSResponder"
fi
alias sourceme="source $HOME/.zshrc"

# Path Section
# code (macOS app bundle; Linux packages put it on PATH already)
if [[ -d "/Applications/Visual Studio Code.app" ]]; then
  export PATH="/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$PATH"
fi
# my custom scripts that I want added to my path
export PATH="$HOME/dotfiles/bin/user:$PATH"

# enable fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Auto-activate virtual environments on directory change
auto_activate_venv() {
    local venv_dirs=(venv .venv)

    for venv_dir in "${venv_dirs[@]}"; do
        if [[ -f "$venv_dir/bin/activate" ]]; then
            local venv_path="$PWD/$venv_dir"
            if [[ "$venv_path" != "$VIRTUAL_ENV" ]]; then
                source "$venv_dir/bin/activate"
            fi
            return
        fi
    done
}

chpwd() {
    auto_activate_venv
}

auto_activate_venv

# Source local configuration if it exists
if [[ -f "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi

export GPG_TTY=$(tty)
export PATH="$HOME/.local/bin:$PATH"
