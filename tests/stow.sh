#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
export HOME="$scratch/test home"
unset XDG_CONFIG_HOME
mkdir -p "$HOME/.config/fish"
# Use a disposable repo too: a regression enabling --adopt must not edit sources.
cp -R dots modules "$scratch/"
cd "$scratch"

fail() { echo "FAIL: $*" >&2; exit 1; }
config=$HOME/.config
./dots
[[ ! -e $config/mise ]] || fail 'preview wrote to HOME'
if ./dots link --adopt; then fail 'accepted Stow option as a module'; fi
if ./dots link ../modules; then fail 'accepted path traversal'; fi

echo '--adopt' > "$HOME/.stowrc"
echo 'local settings' > "$config/fish/config.fish"
if ./dots link mise fish; then fail 'accepted conflicting configuration'; fi
[[ ! -L $config/fish/config.fish && $(<"$config/fish/config.fish") == 'local settings' ]] ||
    fail 'replaced existing settings'
[[ ! -e $config/mise ]] || fail 'partially applied conflicting selection'
mv "$config/fish/config.fish" "$config/fish/local.fish"

mapfile -t packages < <(./dots list)
./dots link "${packages[@]}"
./dots link "${packages[@]}"
[[ ! -L $config/nvim && ! -L $config/fish ]] || fail 'folded an app directory'
for module in "${packages[@]}"; do
    while IFS= read -r -d '' src; do
        dest=$HOME/${src#"modules/$module/"}
        [[ -L $dest && $dest -ef $src ]] || fail "incorrect link: $dest"
    done < <(find "modules/$module" -type f -print0)
done
./dots unlink fish
[[ ! -L $config/fish/config.fish && -L $config/mise/config.toml ]] ||
    fail 'selective unlink changed the wrong links'
./dots unlink "${packages[@]}"
[[ -z $(find "$HOME" -type l -print -quit) ]] || fail 'left dangling links'
[[ $(<"$config/fish/local.fish") == 'local settings' ]] || fail 'removed local settings'
echo 'Stow lifecycle passed'
