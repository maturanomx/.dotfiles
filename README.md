# dotfiles

```text
Brewfile      packages; `brew bundle` installs them
config.toml   global config managed by mise
git/          git config and global ignore
private/      untracked overlay: private/git/config, private/zsh/envars
zsh/          shell config; plugins in plugins.txt
```

Naming: `<tool>/<file name the tool itself uses, without the dot>`, e.g. `git/config`, `zsh/zshrc`.

Fresh macOS, from this directory (needs [Homebrew](https://brew.sh)):

```sh
brew bundle
mise trust
MISE_CONFIG_DIR=$PWD mise dot apply # once; afterwards zsh's `mise activate` sets it
exec zsh
mise install && hk install
```

Afterwards: `mise dot diff` / `mise dot apply`. zsh caches live in `~/.cache/zsh`; delete it to rebuild.
