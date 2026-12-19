fish_add_path --global "$HOME/.local/bin" "$HOME/.kimi-code/bin" "$HOME/.opencode/bin"
status is-interactive; or return

if test -r /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

if type -q mise
    mise activate fish | source
end

if type -q eza
    alias ls 'eza --icons --group-directories-first'
    alias ll 'ls -la --git'
    alias lt 'ls -T'
end
type -q bat; and abbr -a -- cat 'bat --style=plain'
type -q nvim; and abbr -a -- vim nvim
type -q uv; and abbr -a -- init-venv 'uv venv && source .venv/bin/activate.fish'
if type -q kubectl
    abbr -a -- k kubectl
    abbr -a -- kg 'kubectl get'
    abbr -a -- kd 'kubectl describe'
end

type -q fzf; and fzf --fish | source
type -q zoxide; and zoxide init fish | source
type -q atuin; and atuin init fish | source
type -q starship; and starship init fish | source

if test -r "$__fish_config_dir/local.fish"
    source "$__fish_config_dir/local.fish"
end
