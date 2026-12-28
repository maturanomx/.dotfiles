# dotfiles

```text
Brewfile      packages; `brew bundle` installs them
config.toml   global config managed by mise
git/          git config and global ignore
install       setup script for a fresh Mac
private/      untracked overlay: private/git/config, private/zsh/envars
zsh/          shell config; plugins in plugins.txt
```

Naming: `<tool>/<file name the tool itself uses, without the dot>`, e.g. `git/config`, `zsh/zshrc`.

Fresh macOS (puts the repo in `~/.dotfiles`, override with `DOTFILES`):

```sh
bash -c "$(curl -fsSL https://maturano.mx/dotfiles/install)"
```

Or from a clone or unzipped download: `./install`. Safe to re-run; see the script for its steps.

Afterwards: `mise dot diff` / `mise dot apply`. zsh caches live in `~/.cache/zsh`; delete it to rebuild.
