# dotstack

Personal CachyOS dotfiles. **GNU Stow owns links; mise owns tools.** Neither
installs system packages, changes the login shell, or enables a desktop session
on your behalf. Use a permanent checkout location: moving it breaks links.

## Start small

On an up-to-date Arch/CachyOS system, install prerequisites yourself:

```fish
sudo pacman -S --needed git stow mise fish
cd ~/Projects/dotstack
./dots list
./dots plan mise fish cli
```

`./dots` with no arguments only previews. Resolve any conflicts below, then:

```fish
./dots link mise fish cli
mise trust
mise install --dry-run
mise install
exec fish
```

Review `mise.toml` before trusting. To start with fewer downloads, replace
`mise install` with `mise install eza starship zoxide gh`. Note that `mise exec`
can auto-install the remaining tools; remove unwanted entries from the
manifest for a permanently smaller setup. Run `mise current`
from your home directory to verify. `mise.toml` at the repo root defines tasks;
`modules/mise/.config/mise/config.toml` becomes your **global** toolchain.
Node, Python, Go, Temurin, Bun, uv and CLI versions are pinned; Rust follows
stable. Adjust the manifest, then run `mise install` to update. A project's
own `mise.toml` can select different versions. Don't also initialize fnm,
SDKMAN, or a competing version manager in the same shell.

## Pick modules

| Module | Contents |
| --- | --- |
| `mise` | Global language runtimes and CLI tools |
| `fish` | CachyOS integration when present, mise, abbreviations and optional CLI hooks |
| `cli` | Catppuccin Starship prompt and Zellij bindings |
| `zsh` | Alternative shell with history, completion, aliases and mise; no plugin downloads at login |
| `terminal` | Ghostty and Alacritty; CaskaydiaCove Nerd Font and Mono |
| `editors` | Micro theme and NvChad Neovim setup; first Neovim launch downloads plugins |
| `desktop` | Umbriel, Noctalia with bold Rubik and floating bar, Luciole |
| `fonts` | Fontconfig aliases with Noto fallbacks, not font binaries |
| `niri` | Optional alternative compositor, using Noctalia and Alacritty |

Only `mise fish cli` are selected when omitting names. Install desktop apps,
fonts, Zsh and Neovim separately as needed. The Umbriel bindings use Ghostty,
Luciole, Zen and Variety. The launcher image comes from CachyOS. Install Rubik,
CaskaydiaCove Nerd Font and Noto before using `fonts`. Noctalia state overrides
may take priority over the linked file.

```fish
./dots plan terminal editors fonts
./dots link terminal editors fonts
./dots plan desktop
./dots link desktop
```

After trusting the repo, `mise run plan terminal`, `mise run link terminal`
and `mise run unlink terminal` call the same script. Or use plain Stow:

```fish
stow --dir=modules --target="$HOME" --no-folding --simulate --verbose terminal
```

## Existing machines and rollback

Stow reports a conflict rather than overwriting a real file, even if identical.
Compare each conflict. For example, with an existing Fish config:

If `~/.config/mise/config.toml` already exists (for example, after installing
`gh` with `mise use --global`), compare it with the `mise` module and preserve
any local tool choices before backing it up and linking the module. The module
already includes `gh`.

```fish
diff -u ~/.config/fish/config.fish modules/fish/.config/fish/config.fish
mkdir -p ~/.local/state/dotstack-backup/fish
mv -in ~/.config/fish/config.fish ~/.local/state/dotstack-backup/fish/
./dots plan fish
./dots link fish
```

Keep any local additions in `~/.config/fish/local.fish` or `~/.zsh/local.zsh`.
Do not use `--adopt` to resolve conflicts: it can replace the repo version.
To roll back the example:

```fish
./dots unlink fish
mv -in ~/.local/state/dotstack-backup/fish/config.fish ~/.config/fish/
```

Unlink before moving the checkout or removing a managed file from it.
Unlinking `mise` does not uninstall tools. For a modified file, edit the
repo source and check `git diff`. For new files rerun `link`. If an app
replaces a link with a regular file, compare it as a conflict. Never mirror
all of `~/.config` back into Git.

The wrapper expects the standard `~/.config` location, ignores user `.stowrc`
options and uses file links, not directory symlinks. Keep monitor overrides in
`~/.config/umbriel/outputs.local.toml` (see `examples/outputs.local.toml`;
check your actual mode first). Preserve any current output settings there
**before** switching Umbriel configs. Validate with `umbriel config validate`.

## Checks and origins

`mise run test` or `bash tests/stow.sh` uses a temporary home and real GNU
Stow. No sudo, live deployment, or tool downloads required for the Bash test.

Based on `kazuma-desu/dotfiles` at `bbf5f19` (shell, Neovim, Starship,
Zellij, Stow) and `kazuma-desu/dots` at `34bf0b1` (Fish, desktop, terminals,
Micro), with the local Rubik and Noctalia changes. Excludes generated Micro
syntax files, Fish universal state, browser data, old installer scripts and
machine-specific session state.
