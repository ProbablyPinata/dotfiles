export EDITOR=nvim 
export VISUAL="$EDITOR"
export HOMEBREW_NO_EMOJI=1
export BAT_THEME="ansi"
export VIRTUAL_ENV_DISABLE_PROMPT=1

BREW_PREFIX="$(brew --prefix)"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

setopt EXTENDED_HISTORY
setopt SHARE_HISTORY

# workaround for "unknown" ghostty terminal
if [[ "$TERM_PROGRAM" == "ghostty" ]]; then
    export TERM=xterm-256color
fi


alias zpdf="/Users/stefan/pyzotero/venv/bin/python3 /Users/stefan/pyzotero/main.py ./"
alias zsync="~/pyzotero/venv/bin/python3 ~/pyzotero/main.py ~/downloads/"

alias icloud="cd '/Users/stefan/Library/Mobile Documents/com~apple~CloudDocs'"
alias ls="eza"
alias cd="z"
alias lg="lazygit"
alias config='$(which git) --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias n="nvim"
alias t="zmx"
alias alpacagpu='ssh -L 8082:alpacagpu1.doc.ic.ac.uk:8080 ash16'

source ~/.config/scripts/histfz-widget.zsh

function pomo() {
    local input="$1"
    local hour=$((10#$input / 100))
    local minute=$((10#$input % 100))

    if (( hour < 1 || hour > 12 || minute > 59 )); then
        echo "Usage: pomo HHMM (e.g. pomo 230)"
        return 1
    fi

    local now_seconds
    now_seconds=$(date +%s)

    local today target_seconds best_seconds=0 target best_target=""
    today=$(date +%Y-%m-%d)

    for period in AM PM; do
        local h=$hour
        if [[ "$period" == "AM" ]]; then
            (( h == 12 )) && h=0
        else
            (( h != 12 )) && h=$((h + 12))
        fi

        printf -v target "%02d:%02d" "$h" "$minute"
        target_seconds=$(date -j -f "%Y-%m-%d %H:%M" "$today $target" +%s)

        if (( target_seconds <= now_seconds )); then
            target_seconds=$((target_seconds + 86400))
        fi

        if (( best_seconds == 0 || target_seconds < best_seconds )); then
            best_seconds=$target_seconds
            best_target="$target"
        fi
    done

    local remaining=$((best_seconds - now_seconds))
    printf "Alarm set for %s (%s) — in %dh %dm\n" \
        "$(date -r "$best_seconds" '+%I:%M %p')" \
        "$(date -r "$best_seconds" '+%a %d %b')" \
        "$((remaining / 3600))" "$(((remaining % 3600) / 60))"

    nohup sh -c '
        sleep "$1"
        osascript -e '\''display notification "Break Time" with title "Timer"'\'' &&
        afplay /System/Library/Sounds/Funk.aiff
    ' sh "$remaining" >/dev/null 2>&1 &
}

function ts() {
  output=$(t | awk '{for(i=1;i<=NF;i++) if($i ~ /^name=/) {split($i,a,"="); print a[2]}}' | fzf \
    --print-query \
    --expect=ctrl-n \
    --height=80% \
    --reverse \
    --prompt="zmx> " \
    --header="Enter: select | Ctrl-N: create new" \
    --preview='zmx history {1}' \
    --preview-window=right:60%:follow \
  )

  query=$(echo "$output" | sed -n '1p')
  key=$(echo "$output" | sed -n '2p')
  selected=$(echo "$output" | sed -n '3p')

  if [[ "$key" == "ctrl-n" && -n "$query" ]]; then # indicated new session with ctrl-n
    session_name="$query"
  elif [[ $rc -eq 0 && -n "$selected" ]]; then # selected exicting session
    session_name=$selected
  elif [[ -n "$query" ]]; then # unrecognised query
    session_name="$query"
  else
    return 130
  fi

  zmx attach "$session_name"
}



function p() {
  if [[ -z "$1" ]]; then
    echo "Usage: p <search-term>"
    return 1
  fi

  keepassxc-cli clip ~/secrets/main.kdbx "$*"
}

function e() {
  if [[ -z "$1" ]]; then
    echo "Usage: p <search-term>"
    return 1
  fi

  keepassxc-cli search ~/secrets/main.kdbx "$*"
}

# Shell wrapper to open and navigate using yazi.
# https://yazi-rs.github.io/docs/quick-start/#shell-wrapper
function yaz() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

function pdf() {
  zathura "$1" & disown
}


autoload -Uz vcs_info # enable version control info, in variable vcs_info_msg_0 to be used in prompt
autoload -Uz compinit
compinit -C
## case insensitive path-completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu no

if command -v zmx &> /dev/null; then
  eval "$(zmx completions zsh)"
fi

# complete dotfiles
_comp_options+=(globdots) # With hidden files


# Apply vi-mode bindings after zsh-vi-mode initializes.
zvm_after_init() {
    zle -N histfz-widget
    bindkey -M viins '^R' histfz-widget
    bindkey -M vicmd '^R' histfz-widget
    bindkey -M viins '^@' fzf-tab-complete
    bindkey -M viins '^Y' end-of-line
}

source $BREW_PREFIX/opt/zsh-vi-mode/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh

# after compinit, but before zsh-autosuggestions
source ~/fzf-tab/fzf-tab/fzf-tab.plugin.zsh
zstyle ':fzf-tab:*' fzf-bindings 'ctrl-n:down' 'ctrl-p:up' 'ctrl-e:abort' 'ctrl-y:accept'

source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

eval "$(zoxide init zsh --hook prompt)"

export DBUS_SESSION_BUS_ADDRESS="unix:path=$DBUS_LAUNCHD_SESSION_BUS_SOCKET"

PATH=$PATH:/Applications/sioyek.app/Contents/MacOS
export PATH="/opt/homebrew/bin:$PATH"

export PATH="/opt/homebrew/opt/llvm@18/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/llvm@18/lib"
export CPPFLAGS="-I/opt/homebrew/opt/llvm@18/include"
export CMAKE_PREFIX_PATH="/opt/homebrew/opt/llvm@18"
export CXX="/opt/homebrew/opt/llvm@18/bin"

# Placed here to allow **
eval "$(fzf --zsh)"

[ -f "/Users/stefan/.ghcup/env" ] && . "/Users/stefan/.ghcup/env" # ghcup-env
export PATH="$HOME/.local/bin:$PATH"


# ─────────────────────────────────────────────
# Native zsh prompt
# ─────────────────────────────────────────────

autoload -Uz add-zsh-hook

setopt prompt_subst

_prompt_status=0
_prompt_vi_mode="insert"

_prompt_precmd() {
    _prompt_status=$?
}

add-zsh-hook precmd _prompt_precmd

function zvm_after_select_viins() {
    _prompt_vi_mode="insert"
    zle reset-prompt
}

function zvm_after_select_vicmd() {
    _prompt_vi_mode="normal"
    zle reset-prompt
}

_prompt() {
    local prompt=""
    local reset='%b%f%k'

    local zmx_bg='#484848'
    local host_bg='#dfdfe0'
    local dir_bg='#484848'
    local text='#000000'

    # Status
    local total_jobs=${#jobstates}
    local running_jobs=0
    local status_bg
    local status_block_set=0

    for state in ${(v)jobstates}; do
        [[ "$state" == *running* ]] && ((running_jobs++))
    done

    if (( _prompt_status == 0 )); then
        status_bg='#25be6a'
    else
        status_bg='#ee5396'
    fi


    if [[ -n "$VIRTUAL_ENV" ]]; then
        prompt+="%K{$status_bg}%F{#000000}%B ε"
        status_block_set=1
    fi

    if (( total_jobs > 0 )); then
        prompt+="%K{$status_bg}%F{#000000}%B ${running_jobs}/${total_jobs}%b%f"
        status_block_set=1
    fi

    if (( ! status_block_set )); then
        prompt+="%F{$status_bg}█%f"
    else
        prompt+=" %b%f"
    fi

    # ZMX session
    if [[ -n "$ZMX_SESSION" ]]; then
        prompt+="%K{$zmx_bg}%F{#f2f4f8}%B zmx:$ZMX_SESSION %b%f"
    fi

    # SSH host
    if [[ -n "$SSH_CONNECTION" ]]; then
        prompt+="%F{$host_bg}%K{$zmx_bg}%f"
        prompt+="%K{$host_bg}%F{$text}%B ${HOST} %b%f"
    fi

    # Previous segment → directory
    if [[ -n "$SSH_CONNECTION" ]]; then
        prompt+="%F{$dir_bg}%K{$host_bg}%f"
    elif [[ -n "$ZMX_SESSION" ]]; then
        prompt+="%F{$dir_bg}%K{$zmx_bg}%f"
    else
        prompt+="%F{$dir_bg}%K{#25be6a}%f"
    fi

    # Directory
    prompt+="%K{$dir_bg}%F{#f2f4f8}%B %~ %b%f"

    prompt+="$reset"

    print -r -- "$prompt"
}

PROMPT='$(_prompt) '


# LAST THING IN THE ZSHRC:
source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
