# dotfiles

```text
<tool>/       config for that tool
Brewfile      packages; `brew bundle` installs them
.config/      mise.toml: files to deploy and repo tools; hk and rumdl configs
install       setup script for a fresh Mac
private/      untracked overlay: private/git/config, private/zsh/envars
```

Each file in `<tool>/` takes the name the tool gives it, without the dot (`git/config`, `zsh/zshrc`),
or `config` when the tool has no default name (`ripgrep/config`).
Tools that take their config path from an environment variable read the file in place, via `zsh/zshenv`;
mise puts the rest in `$HOME` (`.config/mise.toml`): it links whole files and folders, merges only the repo's keys
into app settings files, and renders `git/config` as a template.
The exception is `keyboard/us-altgr-intl.keylayout` (Linux's US AltGr-international, with Option as AltGr):
macOS doesn't load layouts from symlinks, so `install` copies it to `~/Library/Keyboard Layouts`
and makes it the only input source.

Custom keybindings (OmniWM, Vicinae, kitty, zsh, fzf) are listed in [KEYBINDINGS.md](KEYBINDINGS.md).

Tools that support themes use [Catppuccin](https://catppuccin.com) Mocha, and Latte for a separate light theme.

Fresh macOS (puts the repo in `~/.dotfiles`, override with `DOTFILES`):

```sh
bash -c "$(curl -fsSL https://maturano.mx/dotfiles/install)"
```

Or from a clone or unzipped download: `./install`. Safe to re-run; see the script for its steps.

Agent skills: add a source to `agents/skills.txt` and re-run `./install`.

Afterwards: `gh auth login`, `az login`, `pi auth login <provider>`, and run `claude`, `copilot` and `cursor-agent`
once to sign in.

In Vicinae, install from the [Raycast Store](vicinae://launch/raycast-compat/store):
GIF Search, Kill Process and Spotify Player; their settings come from `vicinae/settings.json`.

In OmniWM Settings > Appearance > App & Motion, set System-wide Window Corners to Custom with Corner Radius 4,
then quit and reopen the open apps.

OmniWM keeps a 32pt top gap on the DELL P2423D, even for a lone Window: it has no notch, so macOS reserves no
menu bar space there when the menu bar auto-hides.

To sync later changes: `mise dot diff` / `mise dot apply`.
zsh caches live in `~/.cache/zsh`; if completions or plugins look stale, delete it and open a new terminal.
