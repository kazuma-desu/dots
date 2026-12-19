#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
export HOME="$scratch/test home"
packages=(alacritty fish fonts ghostty herdr luciole mise niri noctalia nvim starship umbriel zsh)
mkdir -p "$scratch/repo" "$HOME/.config/fish"
cp -R .stowrc "${packages[@]}" "$scratch/repo/"
cd "$scratch/repo"

stow -n mise fish starship
[[ ! -e $HOME/.config/mise ]]
echo local > "$HOME/.config/fish/config.fish"
if stow mise fish; then
    echo 'Expected a conflict, not an overwrite' >&2
    exit 1
fi
[[ ! -e $HOME/.config/mise && ! -L $HOME/.config/fish/config.fish ]]
mv "$HOME/.config/fish/config.fish" "$HOME/.config/fish/local.fish"

stow "${packages[@]}"
stow "${packages[@]}"
[[ ! -L $HOME/.config/nvim && ! -L $HOME/.config/fish ]]
while IFS= read -r -d '' src; do
    dest=$HOME/${src#*/}
    [[ -L $dest && $dest -ef $src ]] || { echo "Bad link: $dest" >&2; exit 1; }
done < <(find "${packages[@]}" -type f -print0)

stow -D fish
[[ ! -L $HOME/.config/fish/config.fish && -L $HOME/.config/mise/config.toml ]]
stow -D "${packages[@]}"
[[ -z $(find "$HOME" -type l -print -quit) ]]
[[ $(<"$HOME/.config/fish/local.fish") == local ]]
echo 'Stow lifecycle passed'
