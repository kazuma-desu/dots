typeset -U path PATH
path=("$HOME/.local/bin" "$HOME/.kimi-code/bin" "$HOME/.opencode/bin" $path)
source "$HOME/.zsh/options.zsh"
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

if (( $+commands[eza] )); then
  alias ls='eza --icons --group-directories-first'
  alias ll='ls -la --git' lt='ls -T'
fi
(( $+commands[bat] )) && alias cat='bat --style=plain'
(( $+commands[nvim] )) && alias vim=nvim
(( $+commands[uv] )) && alias init-venv='uv venv && source .venv/bin/activate'
(( $+commands[kubectl] )) && alias k=kubectl kg='kubectl get' kd='kubectl describe'
if [[ -o zle && -z ${ZSH_EXECUTION_STRING:-} ]] && (( $+commands[fzf] )); then
  eval "$(fzf --zsh)"
fi
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[atuin] )) && eval "$(atuin init zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"
if [[ -r ~/.zsh/local.zsh ]]; then
  source ~/.zsh/local.zsh
fi
