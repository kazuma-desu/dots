# dots

CachyOS dotfiles. GNU Stow links individual files into `$HOME`; mise manages
the toolchain. Run Stow **from this directory** so it reads `.stowrc`.

## Shell

```fish
sudo pacman -S --needed (cat packages.txt)
stow -nv mise fish starship
```

Review the preview first. If a file already exists, compare it and move it
aside before linking. For example, `mise use --global gh` creates a config;
`gh` is already included here.

```fish
diff -u ~/.config/mise/config.toml mise/.config/mise/config.toml
mv -i ~/.config/mise/config.toml ~/.config/mise/config.toml.bak
```

On a fresh home skip that example. When the preview is clean:

```fish
stow mise fish starship
mise install
exec fish
```

`mise/.config/mise/config.toml` is the only tool list. Edit it before
installing to omit runtimes. Keep local shell settings in
`~/.config/fish/local.fish` or `~/.zsh/local.zsh`.

## Optional packages

Install only the applications you use. Each Stow package works independently.

```fish
# Umbriel desktop and its shortcut targets
sudo pacman -S --needed umbriel noctalia ghostty luciole zen-browser-bin variety cachyos-hello
stow umbriel noctalia ghostty luciole fonts

# Alternative apps
stow alacritty niri zsh nvim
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
