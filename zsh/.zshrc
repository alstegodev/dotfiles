# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

typeset -U path
path=("$HOME/go/bin" "$HOME/.local/bin" $path)

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in Starship
zinit ice as"command" from"gh-r" \
          atclone"./starship init zsh > init.zsh; ./starship completions zsh > _starship" \
          atpull"%atclone" src"init.zsh"
zinit light starship/starship

# Extra completions (must come before compinit)
zinit light zsh-users/zsh-completions

# Load completions
autoload -U compinit && compinit

zinit cdreplay -q

# fzf-tab goes after compinit, but before plugins that wrap widgets
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward


# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Completion styling
eval "$(dircolors -b)"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='ls --color'

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# CLI Pomodoro timer
declare -A pomo_options
pomo_options[long]="50"
pomo_options[short]="25"

pomo_options[longBreak]="10"
pomo_options[shortBreak]="5"

pomo_options[test]="1"

pomodoro () {
    if [ -n "$1" -a -n "${pomo_options[$1]}" ]; then
        val=$1
        echo $val | lolcat
        timer -f ${pomo_options[$val]}m 
        notify-send "POMODORO" "'$val' session done"
        spd-say "Session Done. Good Job"
    else
        echo "usage: pomodoro <${(kj:|:)pomo_options}>" >&2
        return 1
    fi  
}

alias swo="pomodoro 'short'"
alias lwo="pomodoro 'long'"
alias sbr="pomodoro 'shortBreak'"
alias lbr="pomodoro 'longBreak'"

# Syntax highlighting (keep this last)
zinit light zsh-users/zsh-syntax-highlighting
