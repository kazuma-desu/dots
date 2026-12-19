# dots

CachyOS dotfiles. GNU Stow links individual files into `$HOME`; mise manages
the toolchain. Run Stow **from this directory** so it reads `.stowrc`.

## Shell

Pick Zsh or Fish. For Fish, replace `zsh` with `fish` in the commands below.
Both can be linked together and share mise and Starship.

```sh
sudo pacman -S --needed zsh $(cat packages.txt)
stow -nv mise zsh starship
```

Review the preview first. Compare and back up existing files such as
`~/.zshrc` before linking. For example, `mise use --global gh` creates a config;
`gh` is already included here.

```fish
diff -u ~/.config/mise/config.toml mise/.config/mise/config.toml
mv -i ~/.config/mise/config.toml ~/.config/mise/config.toml.bak
```

On a fresh home skip that example. When the preview is clean:

```sh
stow mise zsh starship
mise install
zsh
```

`exit` returns to your previous shell. This does not change your login shell.
Edit `mise/.config/mise/config.toml` before installing to omit runtimes.
Keep local settings in `~/.zsh/local.zsh` or `~/.config/fish/local.fish`.

### Zsh

For plugins, install Antidote once after linking `zsh`:

```sh
git clone --depth 1 --branch v2.4.0 https://github.com/mattmc3/antidote.git ~/.antidote
exec zsh
```

The first launch downloads the plugins in `~/.zsh_plugins.txt` and generates
`~/.zsh_plugins.zsh` outside Git. Edit the list, not the generated file.
Run `antidote update --bundles` to refresh plugins. Without Antidote, native
completion still works. With fzf installed, fzf-tab handles Tab.
Press Esc twice to toggle `sudo` on the current command, or recall the last
command on an empty line. Review it before pressing Enter.

Ctrl-P/N search by prefix. Ctrl-R uses Atuin, then fzf if Atuin is absent.
Use `z` for directory jumps; `cd` stays native. `l`, `la`, `ll`, `lt`, `lr`
and `ld` use eza. `init-venv` creates and activates a uv environment.
If upgrading from the previous Zsh layout, unlink it with the old checkout
first so `~/.zsh/options.zsh` isn't left dangling.

## Optional packages

Install only the applications you use. Each Stow package works independently.

### Herdr and Omo

With `mise` linked, install Core (`hc` or `herdr-core`), Desktop (`herdr-app`)
and `omo` on Linux x86-64. For a launcher entry with the bundled icon:

```sh
mise install herdr-core herdr-app omo
stow herdr
mkdir -p ~/.local/share/icons/hicolor/scalable/apps
ln -s ~/.local/share/mise/installs/herdr-app/global/herdr-app.svg ~/.local/share/icons/hicolor/scalable/apps/herdr-app.svg
```

Desktop requires Vulkan. The launcher uses mise's default shim directory.
Update both Herdr versions and their corresponding release checksums together.

### Desktop and editors

```fish
# Umbriel desktop and its shortcut targets
sudo pacman -S --needed umbriel noctalia ghostty luciole zen-browser-bin variety cachyos-hello
stow umbriel noctalia ghostty luciole fonts

# Alternative apps
stow alacritty niri nvim
```

- Install Rubik separately in `~/.local/share/fonts/`. The `fonts` package
  sets aliases, not font binaries. `cachyos-hello` supplies the launcher icon.
- Copy `examples/outputs.local.toml` to `~/.config/umbriel/outputs.local.toml`
  only after adjusting it for your monitor. Niri shortcuts use Alacritty,
  Firefox, Zed, Nautilus and Noctalia.
- Neovim downloads NvChad plugins on first start. Its config uses a C compiler,
  Tree-sitter CLI, StyLua and the HTML/CSS servers from `vscode-langservers-extracted`.

## Maintenance

Edit linked files in place. Run `stow fish` again for new files or `stow -D fish`
to unlink. Unlink before moving the checkout. Avoid `--adopt` and check for
implicit options in `~/.stowrc`. If migrating from the old `modules/` layout,
unlink with the old checkout first. Test in a disposable home with `bash tests/stow.sh`.
