# dotfiles

```text
config.toml   global config managed by mise
git/          git config and global ignore
private/      untracked overlay; git identity in private/git/config
```

Run from this directory with `mise activate` enabled.

```sh
mise trust && mise install && hk install
mise dot diff
mise dot apply
```
