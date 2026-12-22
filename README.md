# dotfiles

`files/home/` mirrors `$HOME`. mise links each file in it that git tracks: see [`files/home/.config/mise/config.toml`](files/home/.config/mise/config.toml).

## Set up or update a machine

```sh
git clone https://github.com/renechz/dotfiles.git ~/.dotfiles
~/.dotfiles/bin/bootstrap
```

[`bin/bootstrap`](bin/bootstrap) installs Homebrew and mise if they are missing, links the global mise config, and runs `mise bootstrap` (packages, zsh plugins, dotfiles, tools) and `mise prune`. Run it again to update: `git -C ~/.dotfiles pull && ~/.dotfiles/bin/bootstrap`.

## Machine-only files

No repo tracks these files:

- `~/.config/mise/config.local.toml`: tools, tokens (`[env]`), and aliases (`[shell_alias]`) for this machine. `bin/bootstrap` seeds it once from [`files/templates/config.local.toml`](files/templates/config.local.toml) with mode `0600`.
- `~/.gitconfig.local`: git identity and signing. `.gitconfig` includes it. Create it by hand.
