if [[ "$TERM_PROGRAM" == "Apple_Terminal" || "$TERM_PROGRAM" == "ghostty" ]]; then
  POSH_CONFIG="$HOME/ZSHThemes.json"
  if [[ ! -s "$POSH_CONFIG" ]]; then
    POSH_CONFIG="/opt/homebrew/opt/oh-my-posh/themes/catppuccin_mocha.omp.json"
  fi
  eval "$(oh-my-posh init zsh --config "$POSH_CONFIG")"
fi

export TERM=xterm-256color

export PATH=$PATH:$HOME/.spicetify

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

. "$HOME/.local/bin/env"

# Better navigation and search
eval "$(zoxide init zsh)"
source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
source /opt/homebrew/opt/fzf/shell/completion.zsh

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='--height=40% --layout=reverse --border --preview "bat --style=numbers --color=always --line-range :200 {}"'

export BACKTESTING_ENGINE_ROOT="$HOME/Documents/Backtesting Engine"

# Fill these in locally after install if you still use this project.
export BACKTESTER_TWELVEDATA_API_KEY="REPLACE_ME"
export BACKTESTER_MYSQL_PASSWORD="REPLACE_ME"

# Friendlier modern file listings
alias eza='eza --icons=always -a --group-directories-first'
alias ll='eza -l -h --git'
alias la='eza -la --icons=always --group-directories-first'
alias lt='eza --tree --icons=always --level=2'
alias cat='bat --paging=never --style=plain'
alias c='z'
alias ff='fd --hidden --follow --exclude .git'
alias grep='rg'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gdc='git diff --cached'
alias gco='git checkout'
alias gb='git branch'
alias gpl='git pull --rebase'
alias py='python3'
alias ports='lsof -i -P | grep LISTEN'
alias p8050='lsof -i :8050'
alias inbox='aerc-ghostty'

alias be='cd "$BACKTESTING_ENGINE_ROOT"'

venv() {
  local activate_path=""
  if [[ -f "$PWD/.venv/bin/activate" ]]; then
    activate_path="$PWD/.venv/bin/activate"
  elif [[ -f "$BACKTESTING_ENGINE_ROOT/.venv/bin/activate" ]]; then
    activate_path="$BACKTESTING_ENGINE_ROOT/.venv/bin/activate"
  fi

  if [[ -z "$activate_path" ]]; then
    echo "No .venv found in the current directory or Backtesting Engine."
    return 1
  fi

  source "$activate_path"
}

test() {
  (
    cd "$BACKTESTING_ENGINE_ROOT" || return 1
    [[ -f .venv/bin/activate ]] && source .venv/bin/activate
    python3 -m unittest discover -s tests -v
  )
}

runapp() {
  (
    cd "$BACKTESTING_ENGINE_ROOT" || return 1
    [[ -f .venv/bin/activate ]] && source .venv/bin/activate
    python3 gui_main.py
  )
}

# Shell niceties
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
