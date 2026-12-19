typeset -U path PATH
path=("$HOME/.local/bin" "$HOME/.kimi-code/bin" "$HOME/.opencode/bin" $path)
(( $+commands[mise] )) && eval "$(mise activate zsh)"

HISTFILE=$HOME/.zsh_history
HISTSIZE=5000
SAVEHIST=$HISTSIZE
setopt share_history hist_ignore_space hist_ignore_all_dups hist_save_no_dups hist_find_no_dups
unsetopt beep

autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

if (( $+commands[eza] )); then
  alias ls='eza --icons --group-directories-first'
  alias l='eza' la='ls -a' ll='ls -la --git' lt='ls -T'
  alias lr='ls -laR' ld='ls -la --total-size'
fi
(( $+commands[bat] )) && alias cat='bat --style=plain'
(( $+commands[nvim] )) && alias vim=nvim
(( $+commands[uv] )) && alias init-venv='uv venv && source .venv/bin/activate'
if (( $+commands[kubectl] )); then
  alias k=kubectl kg='kubectl get' kd='kubectl describe'
  alias kgel='kubectl get events --sort-by=.lastTimestamp'
  alias kgec='kubectl get events --sort-by=.metadata.creationTimestamp'
fi

# Load Atuin after fzf so Ctrl-R opens Atuin when both are installed.
if [[ -o zle && -z ${ZSH_EXECUTION_STRING:-} ]] && (( $+commands[fzf] )); then
  eval "$(fzf --zsh)"
fi
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[atuin] )) && eval "$(atuin init zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"

if [[ -r ~/.zsh/local.zsh ]]; then
  source ~/.zsh/local.zsh
fi

# Optional distro plugins. Highlighting must see the final widget bindings.
if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
