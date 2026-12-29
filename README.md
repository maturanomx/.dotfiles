# dotfiles

```text
<tool>/       config for that tool
Brewfile      packages; `brew bundle` installs them
config.toml   global config managed by mise
install       setup script for a fresh Mac
private/      untracked overlay: private/git/config, private/zsh/envars
```

Each file in `<tool>/` takes the name the tool gives it, without the dot (`git/config`, `zsh/zshrc`),
or `config` when the tool has no default name (`ripgrep/config`).
Tools that take their config path from an environment variable read the file in place, via `zsh/zshenv`;
mise links the rest into `$HOME` (`config.toml`).

Tools that support themes use [Catppuccin](https://catppuccin.com) Mocha.

Fresh macOS (puts the repo in `~/.dotfiles`, override with `DOTFILES`):

```sh
bash -c "$(curl -fsSL https://maturano.mx/dotfiles/install)"
```

Or from a clone or unzipped download: `./install`. Safe to re-run; see the script for its steps.

Afterwards: `gh auth login` and `az login`.
To sync later changes: `mise dot diff` / `mise dot apply`.
zsh caches live in `~/.cache/zsh`; if completions or plugins look stale, delete it and open a new terminal.
