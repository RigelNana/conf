# Start configuration added by Zim Framework install {{{
#
# User configuration sourced by interactive shells
#

# -----------------
# Zsh configuration
# -----------------

#
# History
#

export XDG_DATA_HOME=$HOME/.local/share
export XDG_CONFIG_HOME=$HOME/.config
export XDG_STATE_HOME=$HOME/.local/state
export XDG_CACHE_HOME=$HOME/.cache
# Remove older command from the history if a duplicate is to be added.
setopt HIST_IGNORE_ALL_DUPS

#
# Input/output
#

# Set editor default keymap to emacs (`-e`) or vi (`-v`)
bindkey -e

# Prompt for spelling correction of commands.
#setopt CORRECT

# Customize spelling correction prompt.
#SPROMPT='zsh: correct %F{red}%R%f to %F{green}%r%f [nyae]? '

# Remove path separator from WORDCHARS.
WORDCHARS=${WORDCHARS//[\/]}

# --------------------
# Module configuration
# --------------------

#
# git
#

# Set a custom prefix for the generated aliases. The default prefix is 'G'.
#zstyle ':zim:git' aliases-prefix 'g'

#
# input
#

# Append `../` to your input for each `.` you type after an initial `..`
#zstyle ':zim:input' double-dot-expand yes

#
# termtitle
#

# Set a custom terminal title format using prompt expansion escape sequences.
# See http://zsh.sourceforge.net/Doc/Release/Prompt-Expansion.html#Simple-Prompt-Escapes
# If none is provided, the default '%n@%m: %~' is used.
#zstyle ':zim:termtitle' format '%1~'

#
# zsh-autosuggestions
#

# Disable automatic widget re-binding on each precmd. This can be set when
# zsh-users/zsh-autosuggestions is the last module in your ~/.zimrc.
ZSH_AUTOSUGGEST_MANUAL_REBIND=1

# Customize the style that the suggestions are shown with.
# See https://github.com/zsh-users/zsh-autosuggestions/blob/master/README.md#suggestion-highlight-style
#ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'

#
# zsh-syntax-highlighting
#

# Set what highlighters will be used.
# See https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters.md
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)

# Customize the main highlighter styles.
# See https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md#how-to-tweak-it
#typeset -A ZSH_HIGHLIGHT_STYLES
#ZSH_HIGHLIGHT_STYLES[comment]='fg=242'

# ------------------
# Initialize modules
# ------------------

ZIM_HOME=${ZDOTDIR:-${HOME}}/.zim
# Download zimfw plugin manager if missing.
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  if (( ${+commands[curl]} )); then
    curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  else
    mkdir -p ${ZIM_HOME} && wget -nv -O ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  fi
fi
# Install missing modules, and update ${ZIM_HOME}/init.zsh if missing or outdated.
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi
# Initialize modules.
source ${ZIM_HOME}/init.zsh
# }}} End configuration added by Zim Framework install

eval "$(mise activate zsh)"
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

eval "$(atuin init zsh)"
if [ -n "$XDG_RUNTIME_DIR" ]; then
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/keyring/ssh"
    export GNOME_KEYRING_CONTROL="$XDG_RUNTIME_DIR/keyring"
fi
export LANG=en_US.UTF-8
export LC_MESSAGES=zh_CN.UTF-8
xrdb -merge ~/.Xresources
#zstyle ':fzf-tab:*' fzf-flags \
#  --color='bg+:#3b4252,bg:#2e3440,spinner:#81a1c1,hl:#88c0d0' \
#  --color='fg:#d8dee9,header:#5e81ac,info:#e5e9f0,pointer:#81a1c1' \
#  --color='marker:#a3be8c,fg+:#eceff4,prompt:#81a1c1,hl+:#88c0d0' \
#  --height=40% --layout=reverse --border=rounded --inline-info
zstyle ':fzf-tab:*' fzf-flags \
  --color='bg+:#4c566a,bg:#2e3440,spinner:#81a1c1,hl:#88c0d0' \
  --color='fg:#d8dee9,header:#5e81ac,info:#e5e9f0,pointer:#ebcb8b' \
  --color='marker:#a3be8c,fg+:#eceff4,prompt:#81a1c1,hl+:#88c0d0' \
  --pointer='❯' \
  --height=80% --layout=reverse --border=rounded \
  --preview-window='bottom:60%:wrap'

zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':fzf-tab:complete:*:*' fzf-preview '
  local clean_word="${word#\$}"

  if (( ${+parameters[$clean_word]} )); then
    print -rl -- "${(P)clean_word}"
  elif [ -d "$realpath" ]; then
    eza --color=always --icons --tree --level=1 "$realpath"
  elif [ -f "$realpath" ]; then
    bat --color=always --style=numbers --theme=Nord "$realpath"
  else
    tldr --color always "$word" 2>/dev/null || man "$word" 2>/dev/null || echo "No preview"
  fi
'

zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':completion:*:*:kill:*:processes' fzf-preview '
  [[ $group == "process ID" ]] && ps -p $word -o comm,stat,pcpu,pmem,args
'
zstyle ':completion:*:*:docker:*:containers' fzf-preview 'docker inspect --format "{{.State.Status}}" $word'
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias lla='eza -lah --icons --group-directories-first'
alias lt='eza --tree --level=4 --icons'


if [[ -n "$ZELLIJ" && "$TERM" == "xterm-kitty" ]]; then
    export TERM="xterm-256color"
    
    TRAPWINCH() {
        :
    }
fi
___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"; if [ -f "${___MY_VMOPTIONS_SHELL_FILE}" ]; then . "${___MY_VMOPTIONS_SHELL_FILE}"; fi
export PATH="$HOME/.config/emacs/bin:$PATH"
