# dotfiles

```text
Brewfile      packages; `brew bundle` installs them
config.toml   global config managed by mise
git/          git config and global ignore
private/      untracked overlay; git identity in private/git/config
```

Run from this directory (needs [Homebrew](https://brew.sh)) with `mise activate` enabled.

```sh
brew bundle
mise trust && mise install && hk install
mise dot diff
mise dot apply
```
